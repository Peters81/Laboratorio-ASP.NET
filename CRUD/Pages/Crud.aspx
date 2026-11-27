<%@ Page Title="Gestión de usuarios" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Crud.aspx.cs" Inherits="CRUD.Pages.Crud" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <%-- Título del formulario --%>
    <div class="d-flex align-items-center justify-content-between flex-wrap gap-2 mb-4"><div><h2 class="mb-1">Gestión de Usuarios</h2><p class="text-muted mb-0"><asp:Literal ID="litSubtitulo" runat="server" /></p></div><a href="<%= ResolveUrl("~/Pages/Index.aspx") %>" class="btn btn-outline-secondary">Volver al listado</a></div>
    <div class="card shadow-sm form-card"><div class="card-body p-4">
        <asp:Label ID="lblMensaje" runat="server" EnableViewState="false" CssClass="d-block mb-3" />
        <asp:ValidationSummary ID="vsErrores" runat="server" ValidationGroup="Usuario" CssClass="alert alert-warning" HeaderText="Revisa los campos:" />
        <%-- Campo de nombre --%>
        <div class="mb-3"><asp:Label ID="lblNombre" runat="server" AssociatedControlID="txtNombre" Text="Nombre" CssClass="form-label fw-semibold" />
            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" MaxLength="100" />
            <asp:RequiredFieldValidator ID="rvNombre" runat="server" ControlToValidate="txtNombre" ErrorMessage="El nombre es obligatorio." Display="Dynamic" CssClass="text-danger small" ValidationGroup="Usuario" />
        </div>
        <%-- Campo de apellido --%>
        <div class="mb-3"><asp:Label ID="lblApellido" runat="server" AssociatedControlID="txtApellido" Text="Apellido" CssClass="form-label fw-semibold" />
            <asp:TextBox ID="txtApellido" runat="server" CssClass="form-control" MaxLength="100" />
            <asp:RequiredFieldValidator ID="rvApellido" runat="server" ControlToValidate="txtApellido" ErrorMessage="El apellido es obligatorio." Display="Dynamic" CssClass="text-danger small" ValidationGroup="Usuario" />
        </div>
        <%-- Campo de fecha de nacimiento --%>
        <div class="mb-4"><asp:Label ID="lblFechaNacimiento" runat="server" AssociatedControlID="txtFechaNacimiento" Text="Fecha de nacimiento" CssClass="form-label fw-semibold" />
            <asp:TextBox ID="txtFechaNacimiento" runat="server" TextMode="Date" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="rvFecha" runat="server" ControlToValidate="txtFechaNacimiento" ErrorMessage="La fecha es obligatoria." Display="Dynamic" CssClass="text-danger small" ValidationGroup="Usuario" />
        </div>
        <%-- Botones para guardar o actualizar --%>
        <div class="d-flex flex-wrap gap-2">
            <asp:Button ID="btnGuardar" runat="server" Text="Registrar usuario" CssClass="btn btn-primary" ValidationGroup="Usuario" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnActualizar" runat="server" Text="Guardar cambios" CssClass="btn btn-primary" ValidationGroup="Usuario" OnClick="btnActualizar_Click" Visible="false" />
            <a class="btn btn-outline-secondary" href="<%= ResolveUrl("~/Pages/Index.aspx") %>">Cancelar</a>
        </div>
    </div></div>
</asp:Content>
