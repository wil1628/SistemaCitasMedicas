<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormPacientes.aspx.vb" Inherits="SistemaCitasMedicas.FormPacientes" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4" style="font-family: Arial, sans-serif; background-color: #939473; padding: 30px; border-radius: 15px;">

        <!-- Card del formulario -->
        <div class="card shadow-lg border-0" style="border-radius: 15px; background-color: #13444d; color: #ffffff;">
            <div class="card-header" style="background-color: #2d5e4c; border-top-left-radius: 15px; border-top-right-radius: 15px;">
                <h4 class="mb-0">Gestión de Pacientes</h4>
            </div>

            <asp:HiddenField ID="editando" runat="server" EnableViewState="true" />

            <div class="card-body" style="padding: 30px;">
                <div class="row g-3">

                    <!-- Nombre -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Nombre:</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control rounded-4" placeholder="Ingrese nombre" Style="border-radius: 10px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                            ErrorMessage="Campo obligatorio, solo texto" ForeColor="red" />
                    </div>

                    <!-- Primer apellido -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Primer Apellido:</label>
                        <asp:TextBox ID="txtApellido1" runat="server" CssClass="form-control rounded-4" placeholder="Ingrese primer apellido" Style="border-radius: 10px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvApe1" runat="server" ControlToValidate="txtApellido1" ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                            ErrorMessage="Campo obligatorio, solo texto" ForeColor="red" />
                    </div>

                    <!-- Segundo apellido -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Segundo Apellido:</label>
                        <asp:TextBox ID="txtApellido2" runat="server" CssClass="form-control rounded-4" placeholder="Ingrese segundo apellido" Style="border-radius: 10px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvApe2" runat="server" ControlToValidate="txtApellido2" ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                            ErrorMessage="Campo obligatorio, solo texto" ForeColor="red" />
                    </div>

                    <!-- Correo -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Correo:</label>
                        <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control rounded-4" placeholder="ejemplo@correo.com" Style="border-radius: 10px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ErrorMessage="Correo inválido" ForeColor="red" />
                    </div>

                    <!-- Teléfono -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Teléfono:</label>
                        <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control rounded-4" placeholder="Ingrese teléfono" Style="border-radius: 10px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono" ValidationExpression="^[0-9]{8}$"
                            ErrorMessage="Debe tener 8 dígitos" ForeColor="red" />
                    </div>

                    <!-- Dirección -->
                    <div class="col-md-8">
                        <label class="form-label fw-bold">Dirección:</label>
                        <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control rounded-4" placeholder="Ingrese dirección completa" Style="border-radius: 10px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion" ValidationExpression="^.{5,}$"
                            ErrorMessage="Campo obligatorio" ForeColor="red" />
                    </div>
                </div>

                <div class="mt-4 text-center">
                    <!-- Botón de Guardar -->
                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn px-4 me-2 rounded-4" OnClick="btnGuardar_Click"
                        Style="background-color: #4f784e; color: #ffffff; border-radius: 10px; font-weight: bold;" />

                    <!-- Botón de Actualizar -->
                    <asp:Button ID="btnActualizar" runat="server" Text="Actualizar" CssClass="btn px-4 rounded-4" OnClick="btnActualizar_Click"
                        Style="background-color: #2d5e4c; color: #ffffff; border-radius: 10px; font-weight: bold;" />

                    <!-- Botón de Cancelar -->
                    <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn px-4 rounded-4" OnClick="btnCancelar_Click"
                        Style="background-color: #252326; color: #ffffff; border-radius: 10px; font-weight: bold;" />
                </div>

                <asp:Label ID="lblMensaje" runat="server" CssClass="alert alert-warning mt-3" Style="border-radius: 10px; background-color: #13444d; color: #ffffff;"></asp:Label>

            </div>
        </div>

        <!-- Tabla de pacientes -->
        <div class="card shadow-sm border-0 mt-4" style="border-radius: 15px; background-color: #939473;">
            <div class="card-header" style="background-color: #2d5e4c; border-top-left-radius: 15px; border-top-right-radius: 15px; color: #ffffff;">
                <h5 class="mb-0">Lista de Pacientes</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <asp:GridView ID="gvPacientes" runat="server" AutoGenerateColumns="False" DataKeyNames="IdPaciente" DataSourceID="SqlPacientes"
                        CssClass="table table-striped table-hover align-middle"
                        OnRowDeleting="gvPacientes_RowDeleting"
                        OnRowUpdating="gvPacientes_RowUpdating"
                        OnRowEditing="gvPacientes_RowEditing"
                        OnSelectedIndexChanged="gvPacientes_SelectedIndexChanged"
                        OnRowCancelingEdit="gvPacientes_RowCancelingEdit"
                        HeaderStyle-BackColor="#2d5e4c"
                        HeaderStyle-CssClass="text-center text-white"
                        RowStyle-CssClass="text-white"
                        Style="background: linear-gradient(135deg, #2d5e4c, #13444d);">

                        <Columns>
                            <asp:CommandField ShowSelectButton="True" ControlStyle-CssClass="btn btn-success me-1 rounded-4" />
                            <asp:CommandField ShowEditButton="False" />
                            <asp:BoundField DataField="IdPaciente" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="IdPaciente" />
                            <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre" />
                            <asp:BoundField DataField="Apellido1" HeaderText="Primer Apellido" SortExpression="Apellido1" />
                            <asp:BoundField DataField="Apellido2" HeaderText="Segundo Apellido" SortExpression="Apellido2" />
                            <asp:BoundField DataField="Correo" HeaderText="Correo" SortExpression="Correo" />
                            <asp:BoundField DataField="Telefono" HeaderText="Teléfono" SortExpression="Telefono" />
                            <asp:BoundField DataField="Direccion" HeaderText="Dirección" SortExpression="Direccion" />
                            <asp:CommandField ShowDeleteButton="True" ControlStyle-CssClass="btn btn-danger me-1 rounded-4" />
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
