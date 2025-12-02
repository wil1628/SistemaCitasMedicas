<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormPerfil.aspx.vb" Inherits="SistemaCitasMedicas.FormPerfil" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h3 class="text-white">Mi Perfil</h3>
        <p class="text-white">Bienvenido, <asp:Label ID="lblUsuario" runat="server"></asp:Label></p>

        <h5 class="text-white mt-3">Mis citas</h5>
        <asp:GridView ID="gvCitas" runat="server" CssClass="table table-striped table-dark"></asp:GridView>
    </div>

</asp:Content>
