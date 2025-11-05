<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormDoctor.aspx.vb" Inherits="SistemaCitasMedicas.FormDoctor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Encabezado -->
    <div class="card-header" style="background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); border-top-left-radius: 15px; border-top-right-radius: 15px; color: white; border-bottom: 2px solid #3a7a5f; padding: 20px;">
        <h4 class="mb-0" style="font-weight: 600; font-size: 1.5rem; text-shadow: 0 1px 2px rgba(0,0,0,0.1);">Gestión de Doctores</h4>
    </div>

    <div class="card-body" style="padding: 25px; background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%);">
        <!-- Barra de búsqueda -->
        <div class="input-group mb-4" style="gap: 15px;">
            <asp:TextBox ID="txtBuscar" runat="server" CssClass="form-control rounded-4"
                placeholder="Buscar por nombre o especialidad"
                Style="background-color: #ffffff; border: 1px solid #ced4da; padding: 12px 20px; font-size: 0.95rem; box-shadow: inset 0 1px 3px rgba(0,0,0,0.1);" />

            <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn rounded-4"
                OnClick="btnBuscar_Click"
                Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; transition: all 0.3s ease; padding: 12px 30px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2); min-width: 120px;" />
        </div>
    </div>

    <asp:HiddenField ID="editando" runat="server" EnableViewState="true" />

    <div class="card shadow-sm border-0 mt-4 p-3"
        style="border-radius: 15px; background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #ffffff;">

        <!-- Formulario para agregar doctor -->
        <div class="mb-4 p-4" style="background: linear-gradient(135deg, #2d5e4c 0%, #1e3e32 100%); color: #fff;">
            <h5 class="mb-4" style="font-weight: 600; font-size: 1.25rem;">Agregar Nuevo Doctor</h5>
            <div class="row g-3">
                <div class="col-md-3">
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control rounded-3"
                        placeholder="Nombre"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                </div>
                <div class="col-md-3">
                    <asp:TextBox ID="txtApellido1" runat="server" CssClass="form-control rounded-3"
                        placeholder="Primer Apellido"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                </div>
                <div class="col-md-3">
                    <asp:TextBox ID="txtApellido2" runat="server" CssClass="form-control rounded-3"
                        placeholder="Segundo Apellido"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                </div>
                <div class="col-md-3">
                    <asp:TextBox ID="txtEspecialidad" runat="server" CssClass="form-control rounded-3"
                        placeholder="Especialidad"
                        Style="background-color: #f8f9fa; border: 1px solid #ced4da; padding: 10px 15px; font-size: 0.9rem;" />
                </div>
            </div>

            <div class="mt-4 d-flex justify-content-end gap-3">
                <asp:Button ID="btnAgregarDoctor" runat="server" Text="Agregar Doctor" CssClass="btn rounded-4"
                    OnClick="btnAgregarDoctor_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; transition: all 0.3s ease; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />

                <asp:Button ID="btnActualizar" runat="server" Text="Actualizar Doctor" CssClass="btn rounded-4"
                    OnClick="btnActualizar_Click"
                    Style="background: linear-gradient(135deg, #4f784e 0%, #3a5c39 100%); color: white; transition: all 0.3s ease; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />

                <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="btn rounded-4"
                    OnClick="btnCancelar_Click"
                    Style="background: linear-gradient(135deg, #444 0%, #222 100%); color: white; padding: 10px 25px; font-weight: 500; box-shadow: 0 2px 4px rgba(0,0,0,0.2);" />
            </div>

            <asp:Label ID="lblMensaje" runat="server" CssClass="alert mt-3 d-block"
                Style="border-radius: 10px; background: linear-gradient(135deg, #13444d 0%, #0a2c33 100%); color: #ffffff; border: 1px solid #1a5a6b; padding: 12px 20px; font-size: 0.9rem;" />
        </div>

        <!-- GridView de doctores -->

        <div class="card-header"
            style="background: linear-gradient(135deg, #2d5e4c 0%, #13444d 100%); border-top-left-radius: 15px; border-top-right-radius: 15px; border-bottom: 2px solid #3a7a5f;">
            <h5 class="mb-0" style="font-weight: 600; font-size: 1.25rem;">Lista de Doctores</h5>
        </div>

        <asp:GridView ID="gvDoctores" runat="server" AutoGenerateColumns="False" DataKeyNames="IdDoctor" DataSourceID="SqlDoctores"
            CssClass="table table-hover table-dark rounded-4 table-striped mt-2"
            OnRowDeleting="gvDoctores_RowDeleting"
            OnRowEditing="gvDoctores_RowEditing"
            OnRowUpdating="gvDoctores_RowUpdating"
            OnRowCancelingEdit="gvDoctores_RowCancelingEdit"
            OnSelectedIndexChanged="gvDoctores_SelectedIndexChanged"
            OnRowDataBound="gvDoctores_RowDataBound"
            Style="background: linear-gradient(135deg, #2d5e4c, #13444d); color: #fff; border-radius: 12px; overflow: hidden;"
            HeaderStyle-BackColor="#2d5e4c"
            HeaderStyle-CssClass="text-white"
            RowStyle-CssClass="text-white">

            <Columns>
                <asp:CommandField ShowSelectButton="True"
                    ControlStyle-CssClass="btn rounded-4 px-4 py-2 fw-semibold"
                    ItemStyle-HorizontalAlign="Center"
                    HeaderStyle-HorizontalAlign="Center"
                    HeaderStyle-CssClass="text-white"
                    ControlStyle-BackColor="#5b756c"
                    ControlStyle-ForeColor="White"
                    ControlStyle-BorderWidth="1px" />
                <asp:BoundField DataField="IdDoctor" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="IdDoctor"
                    ItemStyle-Font-Bold="true" HeaderStyle-CssClass="text-white" ItemStyle-Width="60px" />

                <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre"
                    ItemStyle-Width="150px" HeaderStyle-CssClass="text-white" />

                <asp:BoundField DataField="Apellido1" HeaderText="Primer Apellido" SortExpression="Apellido1"
                    ItemStyle-Width="250px" HeaderStyle-CssClass="text-white" />

                <asp:BoundField DataField="Apellido2" HeaderText="Segundo Apellido" SortExpression="Apellido2"
                    ItemStyle-Width="250px" HeaderStyle-CssClass="text-white" />

                <asp:BoundField DataField="Especialidad" HeaderText="Especialidad" SortExpression="Especialidad"
                    ItemStyle-Width="200px" HeaderStyle-CssClass="text-white" />
                <asp:CommandField ShowDeleteButton="True"
                    ControlStyle-CssClass="btn rounded-4 px-4 py-2 fw-semibold"
                    ItemStyle-HorizontalAlign="Center"
                    HeaderStyle-HorizontalAlign="Center"
                    HeaderStyle-CssClass="text-white"
                    ControlStyle-BackColor="#d55c2b"
                    ControlStyle-ForeColor="White"
                    ControlStyle-BorderWidth="1px" />
            </Columns>
        </asp:GridView>

        <asp:SqlDataSource ID="SqlDoctores" runat="server" ConnectionString="<%$ ConnectionStrings:DB_CitasConnectionString2 %>" ProviderName="<%$ ConnectionStrings:DB_CitasConnectionString2.ProviderName %>" SelectCommand="SELECT * FROM [Doctores]"></asp:SqlDataSource>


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
