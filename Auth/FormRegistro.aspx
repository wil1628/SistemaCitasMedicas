<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormRegistro.aspx.vb" Inherits="SistemaCitasMedicas.FormRegistro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <form id="formRegistro" class="d-flex justify-content-center align-items-center"
        style="background: linear-gradient(135deg, #1b4536 20%, #103024 70%); min-height: 100vh;">
        <div class="container d-flex justify-content-center align-items-center">
            <div class="card shadow-sm border-0 p-4"
                style="width: 420px; border-radius: 15px; background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #ffffff;">
                <h4 class="text-center mb-4 font-monospace"
                    style="font-weight: 600; font-size: 1.5rem;">Registro de Usuario
                </h4>
                <!-- Nombre -->
                <div class="mb-3">
                    <label class="form-label font-monospace fw-semibold">Nombre</label>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control rounded-3"
                        placeholder="Ingrese su nombre"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre"
                        ErrorMessage="El nombre es obligatorio" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Correo -->
                <div class="mb-3">
                    <label class="form-label font-monospace fw-semibold">Correo</label>
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control rounded-3" TextMode="Email"
                        placeholder="ejemplo@correo.com"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                        ErrorMessage="El correo es obligatorio" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revCorreo" runat="server" ControlToValidate="txtCorreo"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Formato de correo inválido" CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>

                <!-- Contraseña -->
                <div class="mb-3">
                    <label class="form-label font-monospace fw-semibold">Contraseña</label>
                    <asp:TextBox ID="txtContrasena" runat="server" CssClass="form-control rounded-3" TextMode="Password"
                        placeholder="Ingrese su contraseña"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvContrasena" runat="server" ControlToValidate="txtContrasena"
                        ErrorMessage="La contraseña es obligatoria" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>


                <!-- Botón -->
                <asp:Button ID="btnRegister" runat="server" Text="Crear Cuenta" CssClass="btn rounded-4 w-100"
                    OnClick="btnRegister_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; padding: 10px 25px; font-weight: 500;" />

                <p class="text-center mt-3">
                    ¿Ya tienes cuenta? <a href="FormLogin.aspx" style="color: #c1e1c1;">Ingresar</a>
                </p>

                <asp:Label ID="lblMensaje" runat="server" CssClass="mt-3 d-block text-center"
                    Style="color: #ffdddd; font-weight: 600;"></asp:Label>

            </div>
        </div>

    </form>

</asp:Content>
