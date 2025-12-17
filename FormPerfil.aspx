<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="FormPerfil.aspx.vb" Inherits="SistemaCitasMedicas.FormPerfil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">
        <h3 class="text-white">Mi Perfil</h3>
        <p class="text-white">
            Bienvenido,
            <asp:Label ID="lblUsuario" runat="server"></asp:Label>
        </p>

        <h5 class="text-white mt-3">Mis citas</h5>
        <asp:GridView ID="gvCitas" runat="server"
            AutoGenerateColumns="False"
            EnableModelValidation="false"
            DataKeyNames="IdCita,IdDoctor"
            DataSourceID="SqlPerfil"
            CssClass="table table-hover table-dark rounded-4 table-striped mt-2"
            OnRowDeleting="gvCitas_RowDeleting"
            OnRowUpdating="gvCitas_RowUpdating"
            OnRowEditing="gvCitas_RowEditing"
            OnRowCancelingEdit="gvCitas_RowCancelingEdit"
            OnRowDataBound="gvCitas_RowDataBound"
            Style="background: linear-gradient(135deg, #2d5e4c, #13444d); color: #fff; border-radius: 12px; overflow: hidden;">

            <Columns>
                <asp:TemplateField HeaderText="Doctor">
                    <ItemTemplate>
                        <%# Eval("Doctor") %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlDoctorEdit" runat="server"
                            CssClass="form-select"
                            DataSourceID="SqlDoctores"
                            DataTextField="NombreCompleto"
                            DataValueField="IdDoctor"
                            SelectedValue='<%# Bind("IdDoctor") %>'>
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Fecha">
                    <ItemTemplate>
                        <%# Eval("fechaCita", "{0:dd/MM/yyyy}") %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtFechaEdit" runat="server"
                            Text='<%# Bind("fechaCita", "{0:yyyy-MM-dd}") %>'
                            TextMode="Date"
                            CssClass="form-control" />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Hora">
                    <ItemTemplate>
                        <%# Eval("horaCita") %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtHoraEdit" runat="server"
                            Text='<%# Bind("horaCita") %>'
                            TextMode="Time"
                            CssClass="form-control" />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Motivo">
                    <ItemTemplate>
                        <%# Eval("motivo") %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtMotivoEdit" runat="server"
                            Text='<%# Bind("motivo") %>'
                            CssClass="form-control" />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:CommandField ShowEditButton="True"
                    ControlStyle-CssClass="btn btn-warning rounded-4 px-3 py-1 fw-semibold"
                    HeaderText="Editar" />

                <asp:CommandField ShowDeleteButton="True"
                    ControlStyle-CssClass="btn rounded-4 px-4 py-2 fw-semibold"
                    ControlStyle-BackColor="#d55c2b"
                    ControlStyle-ForeColor="White"
                    HeaderText="Eliminar" />

            </Columns>
        </asp:GridView>

        <asp:SqlDataSource ID="SqlDoctores" runat="server"
            ConnectionString="<%$ ConnectionStrings:DB_CitasConnectionString4 %>"
            SelectCommand="
        SELECT 
            IdDoctor,
            Nombre + ' ' + Apellido1 + ' ' + Apellido2 AS NombreCompleto
        FROM Doctores
        ORDER BY Nombre"></asp:SqlDataSource>



        <asp:SqlDataSource ID="SqlPerfil" runat="server"
            ConnectionString="<%$ ConnectionStrings:DB_CitasConnectionString4 %>"
            SelectCommand="
        SELECT 
            c.IdCita,
            c.IdDoctor,
            c.IdPaciente,
            d.Nombre + ' ' + d.Apellido1 + ' ' + d.Apellido2 AS Doctor,
            c.fechaCita,
            c.horaCita,
            c.motivo
        FROM Citas c
        INNER JOIN Doctores d ON c.IdDoctor = d.IdDoctor
        WHERE c.IdPaciente = @IdPaciente
        ORDER BY c.fechaCita, c.horaCita">

            <SelectParameters>
                <asp:SessionParameter Name="IdPaciente"
                    SessionField="IdPaciente"
                    Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>


    </div>

</asp:Content>
