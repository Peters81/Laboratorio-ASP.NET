<%@ Page Title="Usuarios" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="CRUD.Pages.Index" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <%-- Título y botón de nuevo usuario --%>
    <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
        <div><h2 class="mb-1">Registro de Usuarios</h2><p class="text-muted mb-0">Consulta y administra los registros del sistema.</p></div>
        <a class="btn btn-primary" href="<%= ResolveUrl("~/Pages/Crud.aspx") %>">+ Nuevo usuario</a>
    </div>
    <asp:Label ID="lblMensaje" runat="server" EnableViewState="false" CssClass="d-block mb-3" />
    <%-- Tabla de usuarios --%>
    <div class="card shadow-sm"><div class="card-body table-responsive">
        <asp:GridView ID="gvusuarios" runat="server" AutoGenerateColumns="False"
            DataKeyNames="IdUsuario" CssClass="table table-hover align-middle mb-0"
            GridLines="None" EmptyDataText="No hay usuarios registrados."
            OnRowCommand="gvusuarios_RowCommand">
            <Columns>
                <asp:BoundField DataField="IdUsuario" HeaderText="ID" />
                <asp:BoundField DataField="Nombre" HeaderText="Nombre" HtmlEncode="true" />
                <asp:BoundField DataField="Apellido" HeaderText="Apellido" HtmlEncode="true" />
                <asp:BoundField DataField="FechaNacimiento" HeaderText="Nacimiento" DataFormatString="{0:dd/MM/yyyy}" HtmlEncode="true" />
                <asp:BoundField DataField="FechaDeInsercion" HeaderText="Registro" DataFormatString="{0:dd/MM/yyyy HH:mm}" HtmlEncode="true" />
                <%-- Botones para ver, editar y anular --%>
                <asp:TemplateField HeaderText="Opciones del administrador">
                    <ItemTemplate>
                        <div class="d-flex flex-wrap gap-1">
                            <asp:LinkButton ID="btnRead" runat="server" Text="Ver" CommandName="Leer" CommandArgument='<%# Eval("IdUsuario") %>' CssClass="btn btn-sm btn-outline-secondary" CausesValidation="false" />
                            <asp:LinkButton ID="btnUpdate" runat="server" Text="Editar" CommandName="Editar" CommandArgument='<%# Eval("IdUsuario") %>' CssClass="btn btn-sm btn-outline-primary" CausesValidation="false" />
                            <asp:LinkButton ID="btnDelete" runat="server" Text="Anular" CommandName="Eliminar" CommandArgument='<%# Eval("IdUsuario") %>' CssClass="btn btn-sm btn-outline-danger" CausesValidation="false" OnClientClick="return confirm('¿Deseas anular este usuario?');" />
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div></div>
</asp:Content>
