Imports System.Data.SqlClient

Public Class FormAgendarCita
    Inherits System.Web.UI.Page
    Dim db As New DataBaseHelper()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        ' Verificar sesión activa
        If Session("Usuario") Is Nothing Then
            Response.Redirect("~/Auth/FormLogin.aspx")
        End If

        If Not IsPostBack Then
            CargarDoctores()
        End If
    End Sub

    Private Sub CargarDoctores()
        ddlDoctor.DataSource = db.getAllDoctores()
        ddlDoctor.DataTextField = "Nombre"
        ddlDoctor.DataValueField = "IdDoctor"
        ddlDoctor.DataBind()

        ddlDoctor.Items.Insert(0, New ListItem("-- Seleccione un doctor --", ""))
    End Sub


    Protected Sub btnAgendar_Click(sender As Object, e As EventArgs)
        ' Validaciones de campos
        If String.IsNullOrWhiteSpace(ddlDoctor.SelectedValue) Or
           String.IsNullOrWhiteSpace(txtFecha.Text) Or
           String.IsNullOrWhiteSpace(txtHora.Text) Or
           String.IsNullOrWhiteSpace(txtMotivo.Text) Then

            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Por favor complete todos los campos');", True)
            Return
        End If

        ' Obtener IdPaciente desde la sesión (usuario logueado)
        Dim query As String = "SELECT IdUsuario FROM Usuario WHERE NombreUsuario=@Usuario"
        Dim parametros As New List(Of SqlClient.SqlParameter) From {
            New SqlClient.SqlParameter("@Usuario", Session("Usuario").ToString())
        }
        Dim idPaciente As Integer = Convert.ToInt32(db.ExecuteScalar(query, parametros))

        ' Crear objeto cita
        Dim cita As New Cita() With {
            .IdDoctor = Convert.ToInt32(ddlDoctor.SelectedValue),
            .IdPaciente = idPaciente,
            .FechaCita = Date.Parse(txtFecha.Text).Date,
            .HoraCita = Convert.ToDateTime(txtHora.Text).TimeOfDay,
            .Motivo = txtMotivo.Text.Trim()
        }

        ' Guardar cita
        Dim resultado As String = db.createCita(cita)

        If resultado.Contains("correctamente") Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Cita agendada correctamente');", True)
            LimpiarCampos()
        Else
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Error al agendar la cita');", True)
        End If
    End Sub

    Private Sub LimpiarCampos()
        ddlDoctor.SelectedIndex = 0
        txtFecha.Text = ""
        txtHora.Text = ""
        txtMotivo.Text = ""
    End Sub
End Class
