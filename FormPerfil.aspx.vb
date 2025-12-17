Imports System.Data.SqlClient

Public Class FormPerfil
    Inherits System.Web.UI.Page
    Dim db As New UserDB()
    Dim dbh As New DataBaseHelper()

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        If Session("IdPaciente") Is Nothing Then
            Response.Redirect("~/Auth/FormLogin.aspx")
            Exit Sub
        End If

        If Not IsPostBack Then
            lblUsuario.Text = Session("Usuario")
            gvCitas.DataBind()
        End If

    End Sub

    Protected Sub gvCitas_RowDeleting(sender As Object, e As GridViewDeleteEventArgs)

        Try
            Dim idCita As Integer = Convert.ToInt32(gvCitas.DataKeys(e.RowIndex).Value)
            dbh.deleteCita(idCita)
            gvCitas.DataBind()
            e.Cancel = True

            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showSuccess('Cita eliminada correctamente');", True)

        Catch ex As Exception
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "alert",
                "showError('Error al eliminar la cita');", True)
        End Try

    End Sub

    Protected Sub gvCitas_RowUpdating(sender As Object, e As GridViewUpdateEventArgs)

        Try
            Dim idCita As Integer = Convert.ToInt32(gvCitas.DataKeys(e.RowIndex).Values("IdCita"))

            Dim ddlDoctor As DropDownList =
            CType(gvCitas.Rows(e.RowIndex).FindControl("ddlDoctorEdit"), DropDownList)

            Dim cita As New Cita With {
            .IdCita = idCita,
            .IdPaciente = Convert.ToInt32(Session("IdPaciente")),
            .IdDoctor = Convert.ToInt32(ddlDoctor.SelectedValue),
            .FechaCita = Date.Parse(CType(gvCitas.Rows(e.RowIndex).FindControl("txtFechaEdit"), TextBox).Text),
            .HoraCita = TimeSpan.Parse(CType(gvCitas.Rows(e.RowIndex).FindControl("txtHoraEdit"), TextBox).Text),
            .Motivo = CType(gvCitas.Rows(e.RowIndex).FindControl("txtMotivoEdit"), TextBox).Text
        }

            dbh.updateCita(cita)

            gvCitas.EditIndex = -1
            SqlPerfil.Select(DataSourceSelectArguments.Empty)
            gvCitas.DataBind()

            e.Cancel = True

            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "ok",
            "showSuccess('Cita actualizada correctamente');", True)

        Catch ex As Exception
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "err",
            "showError('Error al actualizar la cita');", True)
        End Try

    End Sub

    Protected Sub gvCitas_RowEditing(sender As Object, e As GridViewEditEventArgs)

        gvCitas.EditIndex = e.NewEditIndex
        gvCitas.DataBind()

    End Sub

    Protected Sub gvCitas_RowCancelingEdit(sender As Object, e As GridViewCancelEditEventArgs)

        gvCitas.EditIndex = -1
        gvCitas.DataBind()

    End Sub

    Protected Sub gvCitas_SelectedIndexChanged(sender As Object, e As EventArgs)

        If Not IsPostBack Then
            lblUsuario.Text = "ID Paciente: " & Session("IdPaciente")
        End If

    End Sub

    Protected Sub gvCitas_RowDataBound(sender As Object, e As GridViewRowEventArgs)

        If e.Row.RowType = DataControlRowType.DataRow Then
            For Each ctrl As Control In e.Row.Controls
                If TypeOf ctrl Is DataControlFieldCell Then

                    For Each child As Control In ctrl.Controls
                        If TypeOf child Is LinkButton Then
                            Dim btn As LinkButton = CType(child, LinkButton)

                            If btn.CommandName = "Delete" Then
                                btn.OnClientClick = "return confirm('¿Está seguro que desea eliminar esta cita?');"
                            End If

                        End If
                    Next
                End If
            Next
        End If
    End Sub
End Class