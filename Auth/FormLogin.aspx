<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormLogin.aspx.vb" Inherits="SistemaCitasMedicas.FormLogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <form id="formLogin" class="d-flex justify-content-center align-items-center"
        style="background: linear-gradient(135deg, #1b4536 20%, #103024 70%);">
        <div class="container d-flex justify-content-center align-items-center">
            <div class="card shadow-sm border-0 p-4"
                style="width: 420px; border-radius: 15px; background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #ffffff;">

                <h4 class="text-center mb-4 font-monospace"
                    style="font-weight: 600; font-size: 1.5rem;">Inicio de Sesión 
                </h4>

                <!-- Email -->
                <div class="mb-3">
                    <asp:Label ID="lblEmail" runat="server" Text="Correo electrónico"
                        CssClass="form-label font-monospace fw-semibold"></asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control rounded-3" TextMode="Email"
                        placeholder="Ingrese su correo"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px;" />
                </div>

                <!-- Contraseña -->
                <div class="mb-3">
                    <asp:Label ID="lblContrasena" runat="server" Text="Contraseña"
                        CssClass="form-label font-monospace fw-semibold"></asp:Label>
                    <asp:TextBox ID="txtContrasena" runat="server" CssClass="form-control rounded-3" TextMode="Password"
                        placeholder="Ingrese su contraseña"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px;" />
                </div>


                <asp:Button ID="btnLogin" runat="server" Text="Ingresar"
                    CssClass="btn rounded-4 w-100"
                    OnClick="btnLogin_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; transition: all 0.3s ease; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />

                <p class="text-center mt-3">
                    ¿No tienes una cuenta? 
                    <a href="FormRegistro.aspx" style="color: #a8e6a3; text-decoration: underline;">Registrarse
                    </a>
                </p>

                <asp:Label ID="lblMensaje" runat="server" CssClass="alert mt-3 d-none"
                    Style="border-radius: 10px; background: linear-gradient(135deg, #13444d 0%, #0a2c33 100%); color: #ffffff; border: 1px solid #1a5a6b; padding: 12px 20px; font-size: 0.9rem;" />

            </div>
        </div>
    </form>

    <style>
        .btn {
            transition: transform 0.3s, background-color 0.3s;
        }

            .btn:hover {
                transform: scale(1.05);
                opacity: 0.9;
            }
    </style>

</asp:Content>
