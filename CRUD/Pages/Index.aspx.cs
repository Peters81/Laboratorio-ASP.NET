using System;
using System.Configuration;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using MySql.Data.MySqlClient;

namespace CRUD.Pages
{
    public partial class Index : Page
    {
        // Conexión con la base de datos
        private string Conexion { get { return ConfigurationManager.ConnectionStrings["conexion"].ConnectionString; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Cargar usuarios al abrir la página
                CargarTabla();
                if (Request.QueryString["ok"] == "1") MostrarMensaje("Operación realizada correctamente.", false);
            }
        }

        // Cargar tabla de usuarios
        private void CargarTabla()
        {
            try
            {
                using (var con = new MySqlConnection(Conexion))
                using (var da = new MySqlDataAdapter("sp_load", con))
                {
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    var dt = new DataTable();
                    da.Fill(dt);
                    gvusuarios.DataSource = dt;
                    gvusuarios.DataBind();
                }
            }
            catch (Exception)
            {
                MostrarMensaje("No se pudo cargar la tabla. Comprueba MySQL, el script SQL y Web.config.", true);
            }
        }

        // Botones de ver, editar y anular
        protected void gvusuarios_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;
            if (e.CommandName == "Leer") Response.Redirect("~/Pages/Crud.aspx?id=" + id + "&op=leer");
            else if (e.CommandName == "Editar") Response.Redirect("~/Pages/Crud.aspx?id=" + id + "&op=editar");
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    using (var con = new MySqlConnection(Conexion))
                    using (var cmd = new MySqlCommand("sp_delete", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("_idUsuario", MySqlDbType.Int32).Value = id;
                        con.Open();
                        // Anular usuario sin borrarlo
                        cmd.ExecuteNonQuery();
                    }
                    CargarTabla();
                    MostrarMensaje("Usuario anulado correctamente.", false);
                }
                catch (Exception)
                {
                    MostrarMensaje("No se pudo anular el usuario. Comprueba la conexión con MySQL.", true);
                }
            }
        }

        // Mostrar mensajes de la página
        private void MostrarMensaje(string mensaje, bool error)
        {
            lblMensaje.Text = Server.HtmlEncode(mensaje);
            lblMensaje.CssClass = error ? "alert alert-danger d-block mb-3" : "alert alert-success d-block mb-3";
        }
    }
}
