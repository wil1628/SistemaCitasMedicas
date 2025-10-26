<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormPacientes.aspx.vb" Inherits="SistemaCitasMedicas.FormPacientes" ValidateRequest="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4">
        <div class="card shadow-lg border-0">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0"><i class="fa fa-user"></i>Gestión de Pacientes</h4>
            </div>

            <asp:HiddenField ID="editando" runat="server" EnableViewState="true" />

            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Nombre:</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ingrese nombre"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                            ErrorMessage="Campo obligatorio, solo texto" ForeColor="Red" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label fw-bold">Primer Apellido:</label>
                        <asp:TextBox ID="txtApellido1" runat="server" CssClass="form-control" placeholder="Ingrese primer apellido"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvApe1" runat="server" ControlToValidate="txtApellido1" ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                            ErrorMessage="Campo obligatorio, solo texto" ForeColor="Red" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label fw-bold">Segundo Apellido:</label>
                        <asp:TextBox ID="txtApellido2" runat="server" CssClass="form-control" placeholder="Ingrese segundo apellido"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvApe2" runat="server" ControlToValidate="txtApellido2" ValidationExpression="^[A-Za-zÁÉÍÓÚáéíóúñÑ ]{2,}$"
                            ErrorMessage="Campo obligatorio, solo texto" ForeColor="Red" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label fw-bold">Correo:</label>
                        <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control" placeholder="ejemplo@correo.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCorreo" runat="server" ControlToValidate="txtCorreo" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            ErrorMessage="Correo inválido" ForeColor="Red" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label fw-bold">Teléfono:</label>
                        <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control" placeholder="Ingrese teléfono"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvTelefono" runat="server" ControlToValidate="txtTelefono" ValidationExpression="^[0-9]{8}$"
                            ErrorMessage="Debe tener 8 dígitos" ForeColor="Red" />
                    </div>

                    <div class="col-md-8">
                        <label class="form-label fw-bold">Dirección:</label>
                        <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control" placeholder="Ingrese dirección completa"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" ControlToValidate="txtDireccion" ValidationExpression="^.{5,}$"
                            ErrorMessage="Campo obligatorio" ForeColor="Red" />
                    </div>
                </div>

                <div class="mt-4 text-center">
                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="btn btn-success px-4 me-2" OnClick="btnGuardar_Click" />
                    <asp:Button ID="btnActualizar" runat="server" Text="Actualizar" CssClass="btn btn-primary px-4" OnClick="btnActualizar_Click" />
                </div>

                <asp:Label ID="lblMensaje" runat="server" CssClass="alert alert-warning" ></asp:Label>

            </div>
        </div>

        <!-- Tabla de pacientes -->
        <div class="card shadow-sm border-0 mt-4">
            <div class="card-header bg-light">
                <h5 class="mb-0"><i class="fa fa-list"></i>Lista de Pacientes</h5>
            </div>
            <div class="card-body">
                <asp:GridView ID="gvPacientes" runat="server" AutoGenerateColumns="False" DataKeyNames="IdPaciente" DataSourceID="SqlPacientes"
                    CssClass="table table-striped table-hover table-success" OnRowDeleting="gvPacientes_RowDeleting" OnRowUpdating="gvPacientes_RowUpdating"
                    OnRowEditing="gvPacientes_RowEditing" OnSelectedIndexChanged="gvPacientes_SelectedIndexChanged" OnRowCancelingEdit="gvPacientes_RowCancelingEdit">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" ControlStyle-CssClass="btn btn-success" />
                        <asp:CommandField ShowEditButton="False" ControlStyle-CssClass="btn btn-primary" />
                        <asp:BoundField DataField="IdPaciente" HeaderText="IdPaciente" InsertVisible="False" ReadOnly="True" SortExpression="IdPaciente" />
                        <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre" />
                        <asp:BoundField DataField="Apellido1" HeaderText="Apellido1" SortExpression="Apellido1" />
                        <asp:BoundField DataField="Apellido2" HeaderText="Apellido2" SortExpression="Apellido2" />
                        <asp:BoundField DataField="Correo" HeaderText="Correo" SortExpression="Correo" />
                        <asp:BoundField DataField="Telefono" HeaderText="Telefono" SortExpression="Telefono" />
                        <asp:BoundField DataField="Direccion" HeaderText="Direccion" SortExpression="Direccion" />
                        <asp:CommandField ShowDeleteButton="True" ControlStyle-CssClass="btn btn-danger" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlPacientes" runat="server" ConnectionString="<%$ ConnectionStrings:DB_CitasConnectionString %>" ProviderName="<%$ ConnectionStrings:DB_CitasConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [Pacientes]"></asp:SqlDataSource>
            </div>
        </div>
    </div>


</asp:Content>
