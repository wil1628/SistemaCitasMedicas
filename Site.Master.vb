Public Class SiteMaster
    Inherits MasterPage
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load

        If Not IsPostBack Then
            ' Si no hay sesión → solo mostrar Login y Registro
            If Session("Usuario") Is Nothing Then
                navPacientes.Visible = False
                navDoctores.Visible = False
                navCitas.Visible = False
                navAgendar.Visible = False
                navPerfil.Visible = False
                navLogout.Visible = False

                navLogin.Visible = True
                navRegistro.Visible = True

            Else
                ' Si hay sesión → ocultar Login y Registro
                navLogin.Visible = False
                navRegistro.Visible = False

                ' Mostrar Perfil y Logout
                navPerfil.Visible = True
                navLogout.Visible = True
                navAgendar.Visible = True

                ' Control por rol
                If Session("Rol").ToString() = "Administrador" Then
                    navPacientes.Visible = True
                    navDoctores.Visible = True
                    navCitas.Visible = True
                    navAgendar.Visible = False ' Admin no agenda citas
                Else
                    navPacientes.Visible = False
                    navDoctores.Visible = False
                    navCitas.Visible = False
                    navAgendar.Visible = True ' Usuario sí agenda citas
                End If
            End If
        End If

    End Sub
End Class