Public Class FormPacientes
    Inherits System.Web.UI.Page

    Public paciente As New Paciente()
    Dim db As New DataBaseHelper()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        'Boton de actualizar invisible al cargar la página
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

    'Metodo para eliminar paciente
    Protected Sub gvPacientes_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        Try
            Dim idPaciente As Integer = Convert.ToInt32(gvPacientes.DataKeys(e.RowIndex).Value)
            db.deletePaciente(idPaciente)
            e.Cancel = True
            gvPacientes.DataBind()

        Catch ex As Exception

            lblMensaje.Text = "Error al eliminar el paciente: " & ex.Message

        End Try

    End Sub

    'Metodo para actualizar paciente
    Protected Sub gvPacientes_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)

        Dim idPaciente As Integer = Convert.ToInt32(gvPacientes.DataKeys(e.RowIndex).Value)
        Dim paciente As Paciente = New Paciente With {
            .Nombre = e.NewValues("Nombre"),
            .Apellido1 = e.NewValues("Apellido1"),
            .Apellido2 = e.NewValues("Apellido2"),
            .Correo = e.NewValues("Correo"),
            .Telefono = e.NewValues("Telefono"),
            .Direccion = e.NewValues("Direccion"),
            .IdPaciente = idPaciente
        }

        db.updatePaciente(paciente)
        gvPacientes.DataBind()
        gvPacientes.EditIndex = -1

    End Sub

    'Método para editar paciente
    Protected Sub gvPacientes_RowEditing(sender As Object, e As GridViewEditEventArgs)

        gvPacientes.EditIndex = e.NewEditIndex
        gvPacientes.DataBind()

    End Sub

    'Método para seleccionar paciente
    Protected Sub gvPacientes_SelectedIndexChanged(sender As Object, e As EventArgs)

        Dim row As GridViewRow = gvPacientes.SelectedRow()
        Dim idPaciente As Integer = Convert.ToInt32(row.Cells(1).Text)
        Dim paciente As Paciente = New Paciente()

        txtNombre.Text = row.Cells(2).Text
        txtApellido1.Text = row.Cells(3).Text
        txtApellido2.Text = row.Cells(4).Text
        txtCorreo.Text = row.Cells(5).Text
        txtTelefono.Text = row.Cells(6).Text
        txtDireccion.Text = row.Cells(7).Text


        editando.Value = idPaciente.ToString()

        'Boton de actualizar visible
        btnActualizar.Visible = True
        'Boton de guardar invisible
        btnGuardar.Visible = False

    End Sub

    'Método para guardar paciente
    Protected Sub btnGuardar_Click(sender As Object, e As EventArgs)
        ' Validación de campos obligatorios
        If String.IsNullOrWhiteSpace(txtNombre.Text) Or
           String.IsNullOrWhiteSpace(txtApellido1.Text) Or
           String.IsNullOrWhiteSpace(txtCorreo.Text) Then

            lblMensaje.Text = "Debe completar los campos obligatorios."
            Return
        End If

        'Validación de formato de correo
        If Not txtCorreo.Text.Contains("@") Then
            lblMensaje.Text = "El correo no tiene un formato válido."
            Return
        End If

        'Validación de campo teléfono
        If Not IsNumeric(txtTelefono.Text) Or txtTelefono.Text.Length <> 8 Then
            lblMensaje.Text = "El teléfono debe ser numérico y tener 8 dígitos."
            Return
        End If

        ' Validación de controles de validación
        If Not Page.IsValid Then
            lblMensaje.Text = "Corrija los campos marcados en rojo."
            Return
        End If

        paciente.Nombre = txtNombre.Text
        paciente.Apellido1 = txtApellido1.Text
        paciente.Apellido2 = txtApellido2.Text
        paciente.Correo = txtCorreo.Text
        paciente.Telefono = txtTelefono.Text
        paciente.Direccion = txtDireccion.Text

        If db.createPaciente(paciente) Then
            lblMensaje.Text = "Paciente guardado correctamente."
            gvPacientes.DataBind()
            txtNombre.Text = ""
            txtApellido1.Text = ""
            txtApellido2.Text = ""
            txtCorreo.Text = ""
            txtTelefono.Text = ""
            txtDireccion.Text = ""
        Else
            lblMensaje.Text = "Error al guardar el paciente."
        End If

        gvPacientes.DataBind()


    End Sub

    'Método para actualizar paciente desde los campos de texto
    Protected Sub btnActualizar_Click(sender As Object, e As EventArgs)

        'Validación de campos obligatorios
        If String.IsNullOrWhiteSpace(txtNombre.Text) Or
           String.IsNullOrWhiteSpace(txtApellido1.Text) Or
           String.IsNullOrWhiteSpace(txtCorreo.Text) Then

            lblMensaje.Text = "Debe completar los campos obligatorios."
            Return
        End If

        'Validación de formato de correo
        If Not txtCorreo.Text.Contains("@") Then
            lblMensaje.Text = "El correo no tiene un formato válido."
            Return
        End If

        'Validación de campo teléfono
        If Not IsNumeric(txtTelefono.Text) Or txtTelefono.Text.Length <> 8 Then
            lblMensaje.Text = "El teléfono debe ser numérico y tener 8 dígitos."
            Return
        End If

        Try
            If String.IsNullOrEmpty(editando.Value) Then
                lblMensaje.Text = "No se encontró el paciente a actualizar."
                Return
            End If

            Dim paciente As Paciente = New Paciente With {
                .Nombre = txtNombre.Text,
                .Apellido1 = txtApellido1.Text,
                .Apellido2 = txtApellido2.Text,
                .Correo = txtCorreo.Text,
                .Telefono = txtTelefono.Text,
                .Direccion = txtDireccion.Text,
                .IdPaciente = editando.Value()
            }

            db.updatePaciente(paciente)
            gvPacientes.DataBind()
            gvPacientes.EditIndex = -1

            'Limpieza
            txtNombre.Text = ""
            txtApellido1.Text = ""
            txtApellido2.Text = ""
            txtCorreo.Text = ""
            txtTelefono.Text = ""
            txtDireccion.Text = ""
            editando.Value = ""

            lblMensaje.Text = "Paciente actualizado correctamente."

        Catch ex As Exception
            lblMensaje.Text = "Error al actualizar el paciente: " & ex.Message
        End Try
    End Sub

    'Método para cancelar edición
    Protected Sub gvPacientes_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)

        gvPacientes.EditIndex = -1
        gvPacientes.DataBind()

    End Sub

    'Método para cancelar la edición desde los campos de texto
    Protected Sub btnCancelar_Click(sender As Object, e As EventArgs)

        ' Limpiar todos los campos
        txtNombre.Text = ""
        txtApellido1.Text = ""
        txtApellido2.Text = ""
        txtCorreo.Text = ""
        txtTelefono.Text = ""
        txtDireccion.Text = ""

        ' Reiniciar el campo Hidden
        editando.Value = ""

        ' Ocultar mensajes
        lblMensaje.Text = ""

        ' Deseleccionar cualquier fila seleccionada en el GridView
        gvPacientes.SelectedIndex = -1

        ' Cancelar edición si alguna fila estaba en modo edición
        If gvPacientes.EditIndex <> -1 Then
            gvPacientes.EditIndex = -1
            gvPacientes.DataBind()
        End If

        ' Mostrar el botón de guardar y ocultar el de actualizar
        btnGuardar.Visible = True
        btnActualizar.Visible = False


    End Sub

    Protected Sub gvPacientes_RowDataBound(sender As Object, e As GridViewRowEventArgs)

        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim btnEliminar As LinkButton = CType(e.Row.Cells(8).Controls(0), LinkButton)
            If btnEliminar.CommandName = "Delete" Then
                btnEliminar.Attributes.Add("onclick", "return confirm('¿Está seguro que desea eliminar este paciente?');")
            End If
        End If

    End Sub
End Class