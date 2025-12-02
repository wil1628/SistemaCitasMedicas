<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormCitas.aspx.vb" Inherits="SistemaCitasMedicas.FormCitas" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4" style="font-family: Arial, sans-serif; background-color: #224638; padding: 30px; border-radius: 15px;">
        <!-- Formulario de Gestión de Citas -->
        <div class="mb-4 p-4"
            style="background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #fff; border-radius: 15px;">
            <h5 class="mb-4" style="font-weight: 600; font-size: 1.5rem;">Registrar nueva Cita</h5>
            <asp:HiddenField ID="Editando" runat="server" EnableViewState="true" />
            <div class="row g-3">
                <!-- PACIENTE -->
                <div class="col-md-4">
                    <label class="form-label">Paciente</label>
                    <asp:DropDownList ID="ddlPaciente" runat="server"
                        CssClass="form-select rounded-3"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px; font-size: .9rem;">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvPaciente" runat="server" ControlToValidate="ddlPaciente"
                        InitialValue="" ErrorMessage="Seleccione un paciente"
                        ForeColor="#ff7b7b" Display="Dynamic" />
                </div>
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
            <!-- Botones -->
            <div class="mt-4 d-flex justify-content-end gap-3">
                <asp:Button ID="btnGuardar" runat="server" Text="Guardar Cita" CssClass="btn rounded-4"
                    OnClick="btnGuardar_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />
                <asp:Button ID="btnActualizar" runat="server" Text="Actualizar Cita" CssClass="btn rounded-4"
                    OnClick="btnActualizar_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />
                <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn rounded-4"
                    OnClick="btnCancelar_Click"
                    Style="background: linear-gradient(135deg, #444 0%, #222 100%); color: white; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />
            </div>
            <!-- Mensaje -->
            <asp:Label ID="lblMensaje" runat="server" CssClass="alert mt-3 d-block"
                Style="border-radius: 10px; background: linear-gradient(135deg, #13444d 0%, #0a2c33 100%); color: #ffffff; border: 1px solid #1a5a6b; padding: 12px 20px; font-size: 0.9rem;" />
        </div>
    </div>
    <!-- TABLA DE CITAS -->
    <div class="card shadow-sm border-0 mt-4"
        style="border-radius: 15px; background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #ffffff;">
        <div class="card-header"
            style="background: linear-gradient(135deg, #2d5e4c 0%, #13444d 100%); border-top-left-radius: 15px; border-top-right-radius: 15px; border-bottom: 2px solid #3a7a5f;">
            <h5 class="mb-0" style="font-weight: 600; font-size: 1.25rem;">Citas Registradas</h5>
        </div>
        <div class="card-body" style="padding: 25px;">
            <div class="table-responsive">
                <asp:GridView ID="gvCitas" runat="server" AutoGenerateColumns="False" DataKeyNames="IdCita" DataSourceID="SqlCitas"
                    CssClass="table table-hover table-dark rounded-4 table-striped mt-2"
                    OnRowDeleting="gvCitas_RowDeleting"
                    OnRowUpdating="gvCitas_RowUpdating"
                    OnRowEditing="gvCitas_RowEditing"
                    OnRowCancelingEdit="gvCitas_RowCancelingEdit"
                    OnSelectedIndexChanged="gvCitas_SelectedIndexChanged"
                    OnRowDataBound="gvCitas_RowDataBound"
                    Style="background: linear-gradient(135deg, #2d5e4c, #13444d); color: #fff; border-radius: 12px; overflow: hidden;">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True"
                            ControlStyle-CssClass="btn rounded-4 px-4 py-2 fw-semibold"
                            ItemStyle-HorizontalAlign="Center"
                            HeaderStyle-HorizontalAlign="Center"
                            HeaderStyle-CssClass="text-white"
                            ControlStyle-BackColor="#5b756c"
                            ControlStyle-ForeColor="White"
                            ControlStyle-BorderWidth="1px"
                            HeaderText="Seleccionar" />
                        <asp:BoundField DataField="IdCita" HeaderText="IDCita" InsertVisible="False" ReadOnly="True"
                            SortExpression="IdCita" ItemStyle-Font-Bold="true" ItemStyle-Width="70px" HeaderStyle-CssClass="text-white" />
                        <asp:BoundField DataField="IdPaciente" HeaderText="IdPaciente" Visible="False" />
                        <asp:BoundField DataField="Paciente" HeaderText="Paciente" SortExpression="Paciente" />
                        <asp:BoundField DataField="IdDoctor" HeaderText="IdDoctor" Visible="False" />
                        <asp:BoundField DataField="Doctor" HeaderText="Doctor" SortExpression="Doctor" />
                        <asp:BoundField DataField="fechaCita" HeaderText="fechaCita" SortExpression="fechaCita" DataFormatString="{0:dd/MM/yyy}" HtmlEncode="false" />
                        <asp:BoundField DataField="horaCita" HeaderText="horaCita" SortExpression="horaCita" />
                        <asp:BoundField DataField="motivo" HeaderText="motivo" SortExpression="motivo" />
                        <asp:CommandField ShowDeleteButton="True"
                            ControlStyle-CssClass="btn rounded-4 px-4 py-2 fw-semibold"
                            ItemStyle-HorizontalAlign="Center"
                            HeaderStyle-HorizontalAlign="Center"
                            HeaderStyle-CssClass="text-white"
                            ControlStyle-BackColor="#d55c2b"
                            ControlStyle-ForeColor="White"
                            ControlStyle-BorderWidth="1px"
                            HeaderText="Eliminar" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlCitas" runat="server"
                    ConnectionString="<%$ ConnectionStrings:DB_CitasConnectionString3 %>"
                    ProviderName="<%$ ConnectionStrings:DB_CitasConnectionString3.ProviderName %>"
                    SelectCommand="
                        SELECT 
                        c.IdCita,
                        c.IdPaciente,  -- AGREGADO
                        p.Nombre + ' ' + p.Apellido1 + ' ' + p.Apellido2 AS Paciente,
                        c.IdDoctor,    -- AGREGADO
                        d.Nombre + ' ' + d.Apellido1 + ' ' + d.Apellido2 AS Doctor,
                        c.fechaCita,
                        c.horaCita,
                        c.motivo
                    FROM Citas c
                    INNER JOIN Pacientes p ON c.IdPaciente = p.IdPaciente
                    INNER JOIN Doctores d ON c.IdDoctor = d.IdDoctor
                    ORDER BY c.IdCita ASC"></asp:SqlDataSource>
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
    </div>
</asp:Content>
