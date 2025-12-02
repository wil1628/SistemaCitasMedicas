Imports System.Data.SqlClient
Imports System.Security.Cryptography
Imports System.Text

Public Class FormRegistro
    Inherits System.Web.UI.Page

    Dim usuarioDB As New UserDB()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs)

        ' Validaciones
        If String.IsNullOrWhiteSpace(txtNombre.Text) Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('El nombre es obligatorio');", True)
            Return
        End If

        If String.IsNullOrWhiteSpace(txtCorreo.Text) Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('El correo es obligatorio');", True)
            Return
        End If

        If Not txtCorreo.Text.Contains("@") Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Formato de correo inválido');", True)
            Return
        End If

        If String.IsNullOrWhiteSpace(txtContrasena.Text) OrElse txtContrasena.Text.Length < 6 Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('La contraseña debe tener al menos 6 caracteres');", True)
            Return
        End If

        ' Crear objeto Usuario con los datos del formulario
        Dim nuevoUsuario As New Usuario()
        nuevoUsuario.NombreUsuario = txtNombre.Text.Trim()
        nuevoUsuario.Contrasena = txtContrasena.Text.Trim()
        nuevoUsuario.Email = txtCorreo.Text.Trim()
        nuevoUsuario.Rol = "Usuario"   ' Por defecto será Usuario
        nuevoUsuario.Activo = True     ' Por defecto activo

        ' Registrar usuario
        Dim resultado As String = usuarioDB.RegisterUser(nuevoUsuario)

        ' Mostrar mensaje con SweetAlert
        If resultado.Contains("registrado") Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Usuario registrado correctamente');", True)

            ' CREAR PACIENTE AUTOMÁTICAMENTE
            Dim idUsuario As Integer = usuarioDB.ObtenerIdUsuarioPorEmail(nuevoUsuario.Email)

            If idUsuario > 0 Then
                Dim connString As String = System.Configuration.ConfigurationManager.ConnectionStrings("DB_CitasConnectionString").ConnectionString

                Using conn As New SqlConnection(connString)
                    conn.Open()

                    Dim queryPaciente As String = "
                INSERT INTO Pacientes (Nombre, Apellido1, Apellido2, Correo, Telefono, Direccion, IdUsuario)
                VALUES (@Nombre, '', '', @Correo, '', '', @IdUsuario)
            "

                    Using cmd As New SqlCommand(queryPaciente, conn)
                        cmd.Parameters.AddWithValue("@Nombre", nuevoUsuario.NombreUsuario)
                        cmd.Parameters.AddWithValue("@Correo", nuevoUsuario.Email)
                        cmd.Parameters.AddWithValue("@IdUsuario", idUsuario)

                        cmd.ExecuteNonQuery()
                    End Using
                End Using
            End If

            ' ============================

            ' Limpiar campos
            txtNombre.Text = ""
            txtContrasena.Text = ""
            txtCorreo.Text = ""

        Else
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('" & resultado & "');", True)
        End If



    End Sub

End Class