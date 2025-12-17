Public Class FormLogin
    Inherits System.Web.UI.Page

    Dim usuarioDB As New UserDB()

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs) Handles btnLogin.Click

        ' Validar credenciales
        Dim usuarioValido As Boolean = usuarioDB.ValidateLogin(txtEmail.Text, txtContrasena.Text)

        If usuarioValido Then
            ' Obtener datos del usuario
            Dim usuarioObj As Usuario = usuarioDB.GetUser(txtEmail.Text)

            ' Guardar en sesión
            Session("Usuario") = usuarioObj.NombreUsuario
            Session("Rol") = usuarioObj.Rol
            Session("IdPaciente") = usuarioObj.IdUsuario

            ' Mensaje de éxito con SweetAlert
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Bienvenido " & usuarioObj.NombreUsuario & "');", True)

            ' Redirigir
            Response.Redirect("~/Default.aspx")
        Else
            ' Credenciales incorrectas → SweetAlert
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Credenciales inválidas.');", True)
        End If



    End Sub
End Class