using System;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Web.UI;
using MySql.Data.MySqlClient;

namespace CRUD.Pages
{
    public partial class Crud : Page
    {
        // Conexión con la base de datos
        private string Conexion { get { return ConfigurationManager.ConnectionStrings["conexion"].ConnectionString; } }
        // Obtener el ID del usuario
        private int IdUsuario
        {
            get { int id; return int.TryParse(Request.QueryString["id"], out id) && id > 0 ? id : 0; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Revisar si vamos a registrar, consultar o editar
                string op = (Request.QueryString["op"] ?? "").ToLowerInvariant();
                if (IdUsuario > 0 && (op == "leer" || op == "editar"))
                {
                    CargarDatos();
                    bool soloLectura = op == "leer";
                    btnGuardar.Visible = false;
                    btnActualizar.Visible = !soloLectura;
                    txtNombre.ReadOnly = soloLectura;
                    txtApellido.ReadOnly = soloLectura;
                    txtFechaNacimiento.Enabled = !soloLectura;
                    litSubtitulo.Text = soloLectura ? "Consulta de usuario" : "Editar información del usuario";
                }
                else
                {
                    litSubtitulo.Text = "Registra un nuevo usuario";
                }
            }
        }

        // Cargar los datos del usuario
        private void CargarDatos()
        {
            try
            {
                using (var con = new MySqlConnection(Conexion))
                using (var da = new MySqlDataAdapter("sp_read", con))
                {
                    da.SelectCommand.CommandType = CommandType.StoredProcedure;
                    da.SelectCommand.Parameters.Add("_idUsuario", MySqlDbType.Int32).Value = IdUsuario;
                    var dt = new DataTable();
                    da.Fill(dt);
                    if (dt.Rows.Count == 0) { Response.Redirect("~/Pages/Index.aspx", false); Context.ApplicationInstance.CompleteRequest(); return; }
                    var fila = dt.Rows[0];
                    txtNombre.Text = Convert.ToString(fila["Nombre"]);
                    txtApellido.Text = Convert.ToString(fila["Apellido"]);
                    txtFechaNacimiento.Text = Convert.ToDateTime(fila["FechaNacimiento"]).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
                }
            }
            catch (Exception)
            {
                MostrarMensaje("No se pudo consultar el usuario. Comprueba la conexión con MySQL.", true);
                btnGuardar.Visible = false;
                btnActualizar.Visible = false;
            }
        }

        // Botón para registrar usuario
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            EjecutarGuardado("sp_insert", false);
        }

        // Botón para actualizar usuario
        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid || IdUsuario <= 0 || Request.QueryString["op"] != "editar") return;
            EjecutarGuardado("sp_update", true);
        }

        // Guardar los datos en MySQL
        private void EjecutarGuardado(string procedimiento, bool actualizar)
        {
            DateTime fecha;
            if (String.IsNullOrWhiteSpace(txtNombre.Text) || String.IsNullOrWhiteSpace(txtApellido.Text) ||
                !DateTime.TryParseExact(txtFechaNacimiento.Text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out fecha) || fecha > DateTime.Today)
            {
                MostrarMensaje("Completa los campos y escribe una fecha válida que no sea futura.", true);
                return;
            }
            try
            {
                using (var con = new MySqlConnection(Conexion))
                using (var cmd = new MySqlCommand(procedimiento, con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    if (actualizar) cmd.Parameters.Add("_idUsuario", MySqlDbType.Int32).Value = IdUsuario;
                    cmd.Parameters.Add("_nombre", MySqlDbType.VarChar).Value = txtNombre.Text.Trim();
                    cmd.Parameters.Add("_apellido", MySqlDbType.VarChar).Value = txtApellido.Text.Trim();
                    cmd.Parameters.Add("_fechaNacimiento", MySqlDbType.Date).Value = fecha;
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                Response.Redirect("~/Pages/Index.aspx?ok=1", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception)
            {
                MostrarMensaje("No se pudieron guardar los datos. Comprueba MySQL y los procedimientos almacenados.", true);
            }
        }

        // Mostrar mensajes del formulario
        private void MostrarMensaje(string mensaje, bool error)
        {
            lblMensaje.Text = Server.HtmlEncode(mensaje);
            lblMensaje.CssClass = error ? "alert alert-danger d-block mb-3" : "alert alert-success d-block mb-3";
        }
    }
}
