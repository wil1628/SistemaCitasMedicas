Imports System.Data.SqlClient

Public Class DataBaseHelper

    'Métodos para Pacientes
    '**********************************************************************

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

    'Métodos para Doctores

    '**********************************************************************

    'Crear Doctor
    Public Function createDoctor(doctor As Doctor) As Boolean

        Try

            Dim sql As String = "INSERT INTO Doctores(Nombre, Apellido1, Apellido2, Especialidad)
                                 VALUES(@Nombre, @Apellido1, @Apellido2, @Especialidad)"

            Dim parameters As New List(Of SqlParameter) From {
                New SqlParameter("@Nombre", doctor.Nombre),
                New SqlParameter("@Apellido1", doctor.Apellido1),
                New SqlParameter("@Apellido2", doctor.Apellido2),
                New SqlParameter("@Especialidad", doctor.Especialidad)
            }

            Using connection As New SqlConnection(ConnectionString)
                Using Command As New SqlCommand(sql, connection)
                    Command.Parameters.AddRange(parameters.ToArray())
                    connection.Open()
                    Command.ExecuteNonQuery()
                End Using
            End Using

        Catch ex As Exception

            Return False

        End Try

        Return True

    End Function

    'Eliminar doctor

    Public Function deleteDoctor(idDoctor As Integer) As Boolean

        Try
            Dim sql As String = "DELETE FROM Doctores WHERE IdDoctor = @IdDoctor"

            Dim pameters As New List(Of SqlParameter) From {
                New SqlParameter("@IdDoctor", idDoctor)
            }

            Using connection As New SqlConnection(ConnectionString)
                Using Command As New SqlCommand(sql, connection)
                    Command.Parameters.AddRange(pameters.ToArray())
                    connection.Open()
                    Command.ExecuteNonQuery()
                End Using
            End Using

        Catch ex As Exception

            Return False

        End Try

        Return True

    End Function

    'Actualizar Doctor

    Public Function updateDoctor(ByRef doctor As Doctor) As String
        Try
            Dim sql As String = "UPDATE Doctores SET 
                                    Nombre = @Nombre,
                                    Apellido1 = @Apellido1,
                                    Apellido2 = @Apellido2,
                                    Especialidad = @Especialidad
                                 WHERE IdDoctor = @IdDoctor"
            Dim parameters As New List(Of SqlParameter) From {
                New SqlParameter("@Nombre", doctor.Nombre),
                New SqlParameter("@Apellido1", doctor.Apellido1),
                New SqlParameter("@Apellido2", doctor.Apellido2),
                New SqlParameter("@Especialidad", doctor.Especialidad),
                New SqlParameter("@IdDoctor", doctor.IdDoctor)
            }
            Using connection As New SqlConnection(ConnectionString)
                Using command As New SqlCommand(sql, connection)
                    command.Parameters.AddRange(parameters.ToArray())
                    connection.Open()
                    command.ExecuteNonQuery()
                End Using
            End Using
        Catch ex As Exception
            Return "Error al actualizar el doctor: " & ex.Message
        End Try
        Return "Doctor actualizado correctamente"
    End Function

    'Obtener todos los doctores

    Public Function getAllDoctores() As DataTable

        Dim dtDoctores As New DataTable()

        Try
            Dim sql As String = "SELECT * FROM Doctores ORDER BY Nombre ASC"

            Using connection As New SqlConnection(ConnectionString)
                Using adapter As New SqlDataAdapter(sql, connection)
                    adapter.Fill(dtDoctores)
                End Using
            End Using

        Catch ex As Exception

            'Maneja la excepción según sea necesario

        End Try

        Return dtDoctores

    End Function

    'Buscar doctores por nombre o especialidad

    Public Function searchDoctores(filtro As String) As DataTable

        Dim dtDoctores As New DataTable()

        Try
            Dim sql As String = "SELECT * FROM Doctores 
                                WHERE Nombre LIKE @Filtro OR Especialidad LIKE @Filtro 
                                ORDER BY Nombre ASC"

            Using connection As New SqlConnection(ConnectionString)
                Using command As New SqlCommand(sql, connection)
                    command.Parameters.AddWithValue("@Filtro", "%" & filtro & "%")
                    Using adapter As New SqlDataAdapter(command)
                        adapter.Fill(dtDoctores)
                    End Using
                End Using
            End Using
        Catch ex As Exception

            'Maneja la excepción según sea necesario

        End Try

        Return dtDoctores

    End Function



End Class
