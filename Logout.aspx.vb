Public Class Logout
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        ' Limpiar sesión
        Session.Clear()
        Session.Abandon()

        ' Mostrar mensaje con SweetAlert
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
            "showSuccess('Sesión cerrada correctamente');", True)

        ' Redirigir al inicio
        Response.Redirect("~/Default.aspx")
    End Sub

End Class