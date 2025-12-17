Imports System.Security.Cryptography.X509Certificates

Public Class FormCitas
    Inherits System.Web.UI.Page

    Public cita As New Cita()
    Dim db As New DataBaseHelper()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Not IsPostBack Then
            CargarDoctores()
            CargarPacientes()
        End If

        'Ocultar boton de actualizar
        btnActualizar.Visible = False

        ' Verificar si hay sesión activa
        If Session("Usuario") Is Nothing OrElse Session("Rol") Is Nothing Then
            Response.Redirect("~/Default.aspx")
        End If

        ' Verificar rol
        If Session("Rol").ToString() <> "Administrador" Then
            ' Redirigir a Default si no es administrador
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
            "showError('Acceso denegado. Solo administradores pueden entrar aquí.');", True)
            Response.Redirect("~/Default.aspx")
        End If
    End Sub

    Private Sub CargarDoctores()
        ddlDoctor.DataSource = db.getAllDoctores()
        ddlDoctor.DataTextField = "Nombre"
        ddlDoctor.DataValueField = "IdDoctor"
        ddlDoctor.DataBind()

        ddlDoctor.Items.Insert(0, New ListItem("-- Seleccione un doctor --", ""))
    End Sub
    Private Sub CargarPacientes()
        ddlPaciente.DataSource = db.getAllPacientes()
        ddlPaciente.DataTextField = "Nombre"
        ddlPaciente.DataValueField = "IdPaciente"
        ddlPaciente.DataBind()
        ddlPaciente.Items.Insert(0, New ListItem("-- Seleccione un paciente --", ""))
    End Sub
    'Método para guardar cita
    Protected Sub btnGuardar_Click(sender As Object, e As EventArgs)

        'Validaciones de campos
        If String.IsNullOrWhiteSpace(ddlDoctor.SelectedValue) Or
                String.IsNullOrWhiteSpace(ddlPaciente.SelectedValue) Or
                String.IsNullOrWhiteSpace(txtFecha.Text) Or
                String.IsNullOrWhiteSpace(txtHora.Text) Or
                String.IsNullOrWhiteSpace(txtMotivo.Text) Then

            lblMensaje.Text = "Por favor complete todos los campos"
            Return
        End If

        cita.IdDoctor = Convert.ToInt32(ddlDoctor.SelectedValue)
        cita.IdPaciente = Convert.ToInt32(ddlPaciente.SelectedValue)
        cita.FechaCita = Date.Parse(txtFecha.Text).Date
        cita.HoraCita = Convert.ToDateTime(txtHora.Text).TimeOfDay
        cita.Motivo = txtMotivo.Text

        If db.createCita(cita) Then
            lblMensaje.Text = "Cita agregada exitosamente."
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Cita creada correctamente');", True)
            gvCitas.DataBind()

            'Limpiar campos
            ddlDoctor.SelectedValue = ""
            ddlPaciente.SelectedValue = ""
            txtFecha.Text = ""
            txtHora.Text = ""
            txtMotivo.Text = ""
            Editando.Value = ""
        Else
            lblMensaje.Text = "Error al agergar la cita."
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Error al crear la cita');", True)
        End If

        btnActualizar.Visible = False

    End Sub

    'Método para actualizar cita
    Protected Sub btnActualizar_Click(sender As Object, e As EventArgs)

        'Validaciones de campos
        If String.IsNullOrWhiteSpace(ddlDoctor.SelectedValue) Or
                String.IsNullOrWhiteSpace(ddlPaciente.SelectedValue) Or
                String.IsNullOrWhiteSpace(txtFecha.Text) Or
                String.IsNullOrWhiteSpace(txtHora.Text) Or
                String.IsNullOrWhiteSpace(txtMotivo.Text) Then

            lblMensaje.Text = "Por favor complete todos los campos"
            Return
        End If

        Try
            If String.IsNullOrEmpty(Editando.Value) Then
                lblMensaje.Text = "No se encontró la cita a actualizar"
            End If

            Dim cita As Cita = New Cita With {
                .IdPaciente = Convert.ToInt32(ddlPaciente.SelectedValue),
                .IdDoctor = Convert.ToInt32(ddlDoctor.SelectedValue),
                .FechaCita = Date.Parse(txtFecha.Text).Date,
                .HoraCita = Convert.ToDateTime(txtHora.Text).TimeOfDay,
                .Motivo = txtMotivo.Text,
                .IdCita = Editando.Value()
            }

            db.updateCita(cita)
            gvCitas.DataBind()
            gvCitas.EditIndex = -1

            'Limpiar campos
            ddlDoctor.SelectedValue = ""
            ddlPaciente.SelectedValue = ""
            txtFecha.Text = ""
            txtHora.Text = ""
            txtMotivo.Text = ""
            Editando.Value = ""

            lblMensaje.Text = "Cita actualizada correctamente"

        Catch ex As Exception
            lblMensaje.Text = "Error al actualizar la cita: " & ex.Message
        End Try
    End Sub
    Protected Sub btnCancelar_Click(sender As Object, e As EventArgs)

        'Limpiar campos
        ddlDoctor.SelectedValue = ""
        ddlPaciente.SelectedValue = ""
        txtFecha.Text = ""
        txtHora.Text = ""
        txtMotivo.Text = ""
        Editando.Value = ""

        ' Reiniciar el campo Hidden
        Editando.Value = ""

        ' Ocultar mensajes
        lblMensaje.Text = ""

        ' Deseleccionar cualquier fila seleccionada en el GridView
        gvCitas.SelectedIndex = -1

        ' Cancelar edición si alguna fila estaba en modo edición
        If gvCitas.EditIndex <> -1 Then
            gvCitas.EditIndex = -1
            gvCitas.DataBind()
        End If

        ' Mostrar el botón de guardar y ocultar el de actualizar
        btnGuardar.Visible = True
        btnActualizar.Visible = False

    End Sub
    Protected Sub gvCitas_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        Try
            Dim idCita As Integer = Convert.ToInt32(gvCitas.DataKeys(e.RowIndex).Value)
            db.deleteCita(idCita)
            gvCitas.DataBind()
            e.Cancel = True

        Catch ex As Exception

            lblMensaje.Text = "Error al eliminar la cita: " & ex.Message

        End Try

    End Sub
    Protected Sub gvCitas_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)

        Dim idCita As Integer = Convert.ToInt32(gvCitas.DataKeys(e.RowIndex).Value)
        Dim cita As Cita = New Cita With {
            .IdPaciente = Convert.ToInt32(CType(gvCitas.Rows(e.RowIndex).FindControl("ddlDoctorEdit"), DropDownList).SelectedValue),
            .IdDoctor = Convert.ToInt32(CType(gvCitas.Rows(e.RowIndex).FindControl("ddlPacienteEdit"), DropDownList).SelectedValue),
            .FechaCita = Date.Parse(CType(gvCitas.Rows(e.RowIndex).FindControl("txtFechaEdit"), TextBox).Text).Date,
            .HoraCita = Convert.ToDateTime(CType(gvCitas.Rows(e.RowIndex).FindControl("txtHoraEdit"), TextBox).Text).TimeOfDay,
            .Motivo = CType(gvCitas.Rows(e.RowIndex).FindControl("txtMotivoEdit"), TextBox).Text,
            .IdCita = idCita
        }

        db.updateCita(cita)
        gvCitas.EditIndex = -1
        gvCitas.DataBind()

    End Sub
    Protected Sub gvCitas_RowEditing(sender As Object, e As GridViewEditEventArgs)

        gvCitas.EditIndex = e.NewEditIndex
        gvCitas.DataBind()

    End Sub
    Protected Sub gvCitas_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)
    End Sub
    Protected Sub gvCitas_SelectedIndexChanged(sender As Object, e As EventArgs)

        Dim row As GridViewRow = gvCitas.SelectedRow()
        Dim idCita As Integer = Convert.ToInt32(row.Cells(1).Text)
        Dim cita As Cita = New Cita()
        ddlPaciente.SelectedValue = row.Cells(2).Text
        ddlDoctor.SelectedValue = row.Cells(4).Text
        txtFecha.Text = Convert.ToDateTime(row.Cells(6).Text).ToString("yyyy-MM-dd")
        txtHora.Text = Convert.ToDateTime(row.Cells(7).Text).ToString("HH:mm")
        txtMotivo.Text = row.Cells(8).Text

        Editando.Value = idCita.ToString()

        btnActualizar.Visible = True
        btnGuardar.Visible = False

    End Sub
    Protected Sub gvCitas_RowDataBound(sender As Object, e As GridViewRowEventArgs)

        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim btnEliminar As LinkButton = CType(e.Row.Cells(9).Controls(0), LinkButton)
            If btnEliminar.CommandName = "Delete" Then
                btnEliminar.Attributes.Add("onclick", "return confirm('¿Está seguro que desea eliminar esta Cita?');")
            End If
        End If
    End Sub
End Class