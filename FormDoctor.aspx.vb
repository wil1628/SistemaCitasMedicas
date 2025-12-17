Public Class FormDoctor
    Inherits System.Web.UI.Page

    Public doctor As New Doctor()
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



    'Método para buscar doctor
    Protected Sub btnBuscar_Click(sender As Object, e As EventArgs)

        ' Buscar por nombre o especialidad
        Dim criterio As String = txtBuscar.Text.Trim()
        gvDoctores.DataSourceID = "" ' Desactivar el DataSourceID para asignar un DataSource personalizado
        gvDoctores.DataSource = db.searchDoctores(criterio)
        gvDoctores.DataBind()

    End Sub

    'Método para agregar doctor
    Protected Sub btnAgregarDoctor_Click(sender As Object, e As EventArgs)

        'Validaciones de campos
        If String.IsNullOrWhiteSpace(txtNombre.Text) Or
           String.IsNullOrWhiteSpace(txtApellido1.Text) Or
           String.IsNullOrWhiteSpace(txtEspecialidad.Text) Then

            lblMensaje.Text = "Por favor complete todos los campos"
            Return
        End If

        doctor.Nombre = txtNombre.Text
        doctor.Apellido1 = txtApellido1.Text
        doctor.Apellido2 = txtApellido2.Text
        doctor.Especialidad = txtEspecialidad.Text

        If db.createDoctor(doctor) Then
            lblMensaje.Text = "Doctor agregado exitosamente."
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Doctor agregado correctamente');", True)
            gvDoctores.DataBind()
            LimpiarCampos()

        Else
            lblMensaje.Text = "Error al agergar el doctor."
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Error al agregar al doctor');", True)
        End If

        'Boton de actualizar invisible
        btnActualizar.Visible = False


    End Sub

    Protected Sub gvDoctores_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        Try
            Dim idDoctor As Integer = Convert.ToInt32(gvDoctores.DataKeys(e.RowIndex).Value)
            db.deleteDoctor(idDoctor)
            e.Cancel = True
            gvDoctores.DataBind()

        Catch ex As Exception

            lblMensaje.Text = "Error al eliminar el doctor: " & ex.Message
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Error al eliminar el doctor');", True)

        End Try

    End Sub

    Protected Sub gvDoctores_RowEditing(sender As Object, e As GridViewEditEventArgs)

        gvDoctores.EditIndex = e.NewEditIndex
        gvDoctores.DataBind()

    End Sub

    Protected Sub gvDoctores_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)

        Dim idDoctor As Integer = Convert.ToInt32(gvDoctores.DataKeys(e.RowIndex).Value)
        Dim doctor As Doctor = New Doctor With {
            .Nombre = e.NewValues("Nombre"),
            .Apellido1 = e.NewValues("Apellido1"),
            .Apellido2 = e.NewValues("Apellido2"),
            .Especialidad = e.NewValues("Especialidad"),
            .IdDoctor = idDoctor
        }

        db.updateDoctor(doctor)
        gvDoctores.DataBind()
        gvDoctores.EditIndex = -1

    End Sub

    Protected Sub gvDoctores_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)

        gvDoctores.EditIndex = -1
        gvDoctores.DataBind()

    End Sub

    Private Sub LimpiarCampos()
        txtNombre.Text = ""
        txtApellido1.Text = ""
        txtApellido2.Text = ""
        txtEspecialidad.Text = ""
    End Sub

    Protected Sub gvDoctores_SelectedIndexChanged(sender As Object, e As EventArgs)

        Dim row As GridViewRow = gvDoctores.SelectedRow()
        Dim idDoctor As Integer = Convert.ToInt32(row.Cells(1).Text)
        Dim doctor As Doctor = New Doctor()

        txtNombre.Text = row.Cells(2).Text
        txtApellido1.Text = row.Cells(3).Text
        txtApellido2.Text = row.Cells(4).Text
        txtEspecialidad.Text = row.Cells(5).Text

        editando.Value = idDoctor.ToString()

        'Boton de actualizar visible
        btnActualizar.Visible = True
        'Boton de actualizar visible
        btnAgregarDoctor.Visible = False

    End Sub

    Protected Sub btnActualizar_Click(sender As Object, e As EventArgs)

        'Validación de campos obligatorios
        If String.IsNullOrWhiteSpace(txtNombre.Text) Or
           String.IsNullOrWhiteSpace(txtApellido1.Text) Or
           String.IsNullOrWhiteSpace(txtEspecialidad.Text) Then

            lblMensaje.Text = "Debe completar los campos obligatorios."
            Return
        End If

        Try
            If String.IsNullOrEmpty(editando.Value) Then
                lblMensaje.Text = "No se encontró el doctor a actualizar."
                Return
            End If

            Dim doctor As Doctor = New Doctor With {
                .Nombre = txtNombre.Text,
                .Apellido1 = txtApellido1.Text,
                .Apellido2 = txtApellido2.Text,
                .Especialidad = txtEspecialidad.Text,
                .IdDoctor = editando.Value()
            }

            db.updateDoctor(doctor)
            gvDoctores.DataBind()
            gvDoctores.EditIndex = -1

            'Limpieza
            txtNombre.Text = ""
            txtApellido1.Text = ""
            txtApellido2.Text = ""
            txtEspecialidad.Text = ""
            editando.Value = ""

            lblMensaje.Text = "Doctor actualizado correctamente."
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Doctor agregado correctamente');", True)

        Catch ex As Exception
            lblMensaje.Text = "Error al actualizar el doctor: " & ex.Message
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Error al agregar al Doctor');", True)
        End Try

    End Sub

    Protected Sub btnCancelar_Click(sender As Object, e As EventArgs)

        ' Limpiar todos los campos
        txtNombre.Text = ""
        txtApellido1.Text = ""
        txtApellido2.Text = ""
        txtEspecialidad.Text = ""

        ' Reiniciar el campo Hidden
        editando.Value = ""

        ' Ocultar mensajes
        lblMensaje.Text = ""

        ' Deseleccionar cualquier fila seleccionada en el GridView
        gvDoctores.SelectedIndex = -1

        ' Cancelar edición si alguna fila estaba en modo edición
        If gvDoctores.EditIndex <> -1 Then
            gvDoctores.EditIndex = -1
            gvDoctores.DataBind()
        End If

        ' Mostrar el botón de guardar y ocultar el de actualizar
        btnAgregarDoctor.Visible = True
        btnActualizar.Visible = False
    End Sub

    Protected Sub gvDoctores_RowDataBound(sender As Object, e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim btnEliminar As LinkButton = CType(e.Row.Cells(6).Controls(0), LinkButton)
            If btnEliminar.CommandName = "Delete" Then
                btnEliminar.Attributes.Add("onclick", "return confirm('¿Está seguro que desea eliminar este doctor?');")
            End If
        End If
    End Sub
End Class