<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormAgendarCita.aspx.vb" Inherits="SistemaCitasMedicas.FormAgendarCita" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4" style="font-family: Arial, sans-serif; background-color: #224638; padding: 30px; border-radius: 15px;">
        <!-- Formulario de Gestión de Citas -->
        <div class="mb-4 p-4"
            style="background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #fff; border-radius: 15px;">
            <h5 class="mb-4" style="font-weight: 600; font-size: 1.5rem;">Registrar Cita</h5>
            <asp:HiddenField ID="Editando" runat="server" EnableViewState="true" />
            <div class="row g-3">
                <!-- DOCTOR -->
                <div class="col-md-4">
                    <label class="form-label">Doctor</label>
                    <asp:DropDownList ID="ddlDoctor" runat="server"
                        CssClass="form-select rounded-3"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px; font-size: .9rem;">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvDoctor" runat="server" ControlToValidate="ddlDoctor"
                        InitialValue="" ErrorMessage="Seleccione un doctor"
                        ForeColor="#ff7b7b" Display="Dynamic" />
                </div>
                <!-- FECHA -->
                <div class="col-md-2">
                    <label class="form-label">Fecha</label>
                    <asp:TextBox ID="txtFecha" TextMode="Date" runat="server"
                        CssClass="form-control rounded-3"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px; font-size: .9rem;">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFecha" runat="server" ControlToValidate="txtFecha"
                        ErrorMessage="Seleccione la fecha"
                        ForeColor="#ff7b7b" Display="Dynamic" />
                </div>
                <!-- HORA -->
                <div class="col-md-2">
                    <label class="form-label">Hora</label>
                    <asp:TextBox ID="txtHora" TextMode="Time" runat="server"
                        CssClass="form-control rounded-3"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px; font-size: .9rem;">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvHora" runat="server" ControlToValidate="txtHora"
                        ErrorMessage="Seleccione la hora"
                        ForeColor="#ff7b7b" Display="Dynamic" />
                </div>
                <!-- MOTIVO -->
                <div class="col-md-12">
                    <label class="form-label">Motivo de la cita</label>
                    <asp:TextBox ID="txtMotivo" runat="server" TextMode="MultiLine" Rows="3"
                        CssClass="form-control rounded-3"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: .9rem;">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMotivo" runat="server" ControlToValidate="txtMotivo"
                        ValidationExpression="^.{5,}$"
                        ErrorMessage="Describa el motivo (mínimo 5 caracteres)"
                        ForeColor="#ff7b7b" Display="Dynamic" />
                </div>
            </div>

            <!-- Botón Guardar -->
            <div class="mt-4 d-flex justify-content-end">
                <asp:Button ID="btnAgendar" runat="server" Text="Agendar Cita"
                    CssClass="btn rounded-4"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; padding: 10px 25px; font-weight: 500;"
                    OnClick="btnAgendar_Click" />
            </div>

            <!-- Mensaje -->
            <asp:Label ID="lblMensaje" runat="server" CssClass="alert mt-3 d-block"
                Style="border-radius: 10px; background: linear-gradient(135deg, #13444d 0%, #0a2c33 100%); color: #ffffff; border: 1px solid #1a5a6b; padding: 12px 20px; font-size: 0.9rem;" />
        </div>
    </div>


    <!-- Animación para los botones del GridView -->
    <style>
        .btn {
            transition: transform 0.3s, background-color 0.3s;
        }

            .btn:hover {
                transform: scale(1.05);
                opacity: 0.9;
            }

        .table thead th {
            text-align: center;
            font-weight: bold;
        }
    </style>

</asp:Content>

