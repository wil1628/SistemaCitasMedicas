<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormPacientes.aspx.vb" Inherits="SistemaCitasMedicas.FormPacientes" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4" style="font-family: Arial, sans-serif; background-color: #224638; padding: 30px; border-radius: 15px;">

        <!-- Formulario de Gestión de Pacientes -->
        <div class="mb-4 p-4" style="background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #fff; border-radius: 15px;">
            <h5 class="mb-4" style="font-weight: 600; font-size: 1.5rem;">Gestión de Pacientes</h5>

            <asp:HiddenField ID="editando" runat="server" EnableViewState="true" />

            <div class="row g-3">
                <!-- Nombre -->
                <div class="col-md-4">
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control rounded-3"
                        placeholder="Nombre"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre"
                        ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                        ErrorMessage="Campo obligatorio, solo texto" ForeColor="#ffb3b3" />
                </div>

                <!-- Primer Apellido -->
                <div class="col-md-4">
                    <asp:TextBox ID="txtApellido1" runat="server" CssClass="form-control rounded-3"
                        placeholder="Primer Apellido"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                    <asp:RequiredFieldValidator ID="rfvApe1" runat="server" ControlToValidate="txtApellido1"
                        ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                        ErrorMessage="Campo obligatorio, solo texto" ForeColor="#ffb3b3" />
                </div>

                <!-- Segundo Apellido -->
                <div class="col-md-4">
                    <asp:TextBox ID="txtApellido2" runat="server" CssClass="form-control rounded-3"
                        placeholder="Segundo Apellido"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                    <asp:RequiredFieldValidator ID="rfvApe2" runat="server" ControlToValidate="txtApellido2"
                        ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                        ErrorMessage="Campo obligatorio, solo texto" ForeColor="#ffb3b3" />
                </div>

                <!-- Correo -->
                <div class="col-md-4">
                    <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control rounded-3"
                        placeholder="Correo electrónico"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                    <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Correo inválido" ForeColor="#ffb3b3" />
                </div>

                <!-- Teléfono -->
                <div class="col-md-4">
                    <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control rounded-3"
                        placeholder="Teléfono (8 dígitos)"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                    <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono"
                        ValidationExpression="^[0-9]{8}$"
                        ErrorMessage="Debe tener 8 dígitos" ForeColor="#ffb3b3" />
                </div>

                <!-- Dirección -->
                <div class="col-md-8">
                    <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control rounded-3"
                        placeholder="Dirección completa"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                    <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion"
                        ValidationExpression="^.{5,}$"
                        ErrorMessage="Campo obligatorio" ForeColor="#ffb3b3" />
                </div>
            </div>

            <!-- Botones -->
            <div class="mt-4 d-flex justify-content-end gap-3">
                <asp:Button ID="btnGuardar" runat="server" Text="Guardar Paciente" CssClass="btn rounded-4"
                    OnClick="btnGuardar_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />

                <asp:Button ID="btnActualizar" runat="server" Text="Actualizar Paciente" CssClass="btn rounded-4"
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

    <!-- Tabla de pacientes -->
    <div class="card shadow-sm border-0 mt-4"
        style="border-radius: 15px; background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #ffffff;">

        <div class="card-header"
            style="background: linear-gradient(135deg, #2d5e4c 0%, #13444d 100%); border-top-left-radius: 15px; border-top-right-radius: 15px; border-bottom: 2px solid #3a7a5f;">
            <h5 class="mb-0" style="font-weight: 600; font-size: 1.25rem;">Lista de Pacientes</h5>
        </div>

        <div class="card-body" style="padding: 25px;">
            <div class="table-responsive">
                <asp:GridView ID="gvPacientes" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="IdPaciente"
                    DataSourceID="SqlPacientes"
                    CssClass="table table-hover table-dark rounded-4 table-striped mt-2"
                    OnRowDeleting="gvPacientes_RowDeleting"
                    OnRowUpdating="gvPacientes_RowUpdating"
                    OnRowEditing="gvPacientes_RowEditing"
                    OnRowCancelingEdit="gvPacientes_RowCancelingEdit"
                    OnSelectedIndexChanged="gvPacientes_SelectedIndexChanged"
                    OnRowDataBound="gvPacientes_RowDataBound"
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
                        <asp:BoundField DataField="IdPaciente" HeaderText="ID" InsertVisible="False" ReadOnly="True"
                            SortExpression="IdPaciente" ItemStyle-Font-Bold="true" ItemStyle-Width="70px" HeaderStyle-CssClass="text-white" />

                        <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre" ItemStyle-Width="130px" HeaderStyle-CssClass="text-white" />
                        <asp:BoundField DataField="Apellido1" HeaderText="Primer Apellido" SortExpression="Apellido1" ItemStyle-Width="230px" HeaderStyle-CssClass="text-white" />
                        <asp:BoundField DataField="Apellido2" HeaderText="Segundo Apellido" SortExpression="Apellido2" ItemStyle-Width="230px" HeaderStyle-CssClass="text-white" />
                        <asp:BoundField DataField="Correo" HeaderText="Correo" SortExpression="Correo" ItemStyle-Width="200px" HeaderStyle-CssClass="text-white" />
                        <asp:BoundField DataField="Telefono" HeaderText="Teléfono" SortExpression="Telefono" ItemStyle-Width="120px" HeaderStyle-CssClass="text-white" />
                        <asp:BoundField DataField="Direccion" HeaderText="Dirección" SortExpression="Direccion" ItemStyle-Width="250px" HeaderStyle-CssClass="text-white" />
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
                <asp:SqlDataSource ID="SqlPacientes" runat="server" ConnectionString="<%$ ConnectionStrings:DB_CitasConnectionString %>" ProviderName="<%$ ConnectionStrings:DB_CitasConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [Pacientes]"></asp:SqlDataSource>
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
