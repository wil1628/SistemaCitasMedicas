Imports System.Data.SqlClient

Public Class DataBaseHelper

    ' Cadena de conexión
    Private ReadOnly ConnectionString As String = ConfigurationManager.ConnectionStrings("DB_CitasConnectionString").ConnectionString

    'Crear Paciente
    Public Function createPaciente(paciente As Paciente) As Boolean
        Try
            Dim sql As String = "INSERT INTO Pacientes(Nombre, Apellido1, Apellido2, Correo, Telefono, Direccion)
                                 VALUES(@Nombre, @Apellido1, @Apellido2, @Correo, @Telefono, @Direccion)"

            Dim parameters As New List(Of SqlParameter) From {
                New SqlParameter("@Nombre", paciente.Nombre),
                New SqlParameter("@Apellido1", paciente.Apellido1),
                New SqlParameter("@Apellido2", paciente.Apellido2),
                New SqlParameter("@Correo", paciente.Correo),
                New SqlParameter("@Telefono", paciente.Telefono),
                New SqlParameter("@Direccion", paciente.Direccion)
            }

            Using connection As New SqlConnection(ConnectionString)
                Using command As New SqlCommand(sql, connection)
                    command.Parameters.AddRange(parameters.ToArray())
                    connection.Open()
                    command.ExecuteNonQuery()
                End Using
            End Using

        Catch ex As Exception
            Return False
        End Try
        Return True
    End Function

    'Eliminar Paciente
    Public Function deletePaciente(idPaciente As Integer) As Boolean
        Try
            Dim sql As String = "DELETE FROM Pacientes WHERE IdPaciente = @IdPaciente"
            Dim parameters As New List(Of SqlParameter) From {
                New SqlParameter("@IdPaciente", idPaciente)
            }

            Using connection As New SqlConnection(ConnectionString)
                Using command As New SqlCommand(sql, connection)
                    command.Parameters.AddRange(parameters.ToArray())
                    connection.Open()
                    command.ExecuteNonQuery()
                End Using
            End Using

        Catch ex As Exception
            Return False
        End Try
        Return True
    End Function

    'Actualizar Paciente
    Public Function updatePaciente(ByRef paciente As Paciente) As String
        Try
            Dim sql As String = "UPDATE Pacientes SET 
                                    Nombre = @Nombre,
                                    Apellido1 = @Apellido1,
                                    Apellido2 = @Apellido2,
                                    Correo = @Correo,
                                    Telefono = @Telefono,
                                    Direccion = @Direccion
                                 WHERE IdPaciente = @IdPaciente"

            Dim parameters As New List(Of SqlParameter) From {
                New SqlParameter("@Nombre", paciente.Nombre),
                New SqlParameter("@Apellido1", paciente.Apellido1),
                New SqlParameter("@Apellido2", paciente.Apellido2),
                New SqlParameter("@Correo", paciente.Correo),
                New SqlParameter("@Telefono", paciente.Telefono),
                New SqlParameter("@Direccion", paciente.Direccion),
                New SqlParameter("@IdPaciente", paciente.IdPaciente)
            }

            Using connection As New SqlConnection(ConnectionString)
                Using command As New SqlCommand(sql, connection)
                    command.Parameters.AddRange(parameters.ToArray())
                    connection.Open()
                    command.ExecuteNonQuery()
                End Using
            End Using

        Catch ex As Exception
            Return "Error al actualizar el paciente: " & ex.Message
        End Try
        Return "Paciente actualizado correctamente"
    End Function

End Class
