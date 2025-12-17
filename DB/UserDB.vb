Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Security.Cryptography
Imports System.Text

Public Class UserDB

    Private ReadOnly ConnectionString As String = ConfigurationManager.ConnectionStrings("DB_CitasConnectionString").ConnectionString

    'Método para encriptar contraseña con SHA256
    Private Function HashPassword(password As String) As String
        Using sha256 As SHA256 = SHA256.Create()
            Dim bytes As Byte() = Encoding.UTF8.GetBytes(password)
            Dim hash As Byte() = sha256.ComputeHash(bytes)
            Return BitConverter.ToString(hash).Replace("-", "").ToLower()
        End Using
    End Function


    ' REGISTRAR USUARIO
    Public Function RegisterUser(usuario As Usuario) As String
        Try
            Using conn As New SqlConnection(ConnectionString)
                conn.Open()

                Dim sql As String =
                    "INSERT INTO Usuario (NombreUsuario, Contrasena, Email, Rol, Activo)
                     VALUES (@NombreUsuario, @Contrasena, @Email, @Rol, @Activo)"

                Using cmd As New SqlCommand(sql, conn)
                    cmd.Parameters.AddWithValue("@NombreUsuario", usuario.NombreUsuario)
                    cmd.Parameters.AddWithValue("@Contrasena", HashPassword(usuario.Contrasena))
                    cmd.Parameters.AddWithValue("@Email", usuario.Email)
                    cmd.Parameters.AddWithValue("@Rol", usuario.Rol)
                    cmd.Parameters.AddWithValue("@Activo", usuario.Activo)

                    cmd.ExecuteNonQuery()
                End Using
            End Using

            Return "Usuario registrado correctamente"

        Catch ex As Exception
            Return "Error al registrar usuario: " & ex.Message
        End Try
    End Function

    ' VALIDAR LOGIN
    Public Function ValidateLogin(email As String, password As String) As Boolean
        Try
            Using conn As New SqlConnection(ConnectionString)
                conn.Open()

                Dim sql As String =
                    "SELECT COUNT(*) FROM Usuario
                     WHERE Email=@Email AND Contrasena=@Contrasena AND Activo=1"

                Using cmd As New SqlCommand(sql, conn)
                    cmd.Parameters.AddWithValue("@Email", email)
                    cmd.Parameters.AddWithValue("@Contrasena", HashPassword(password))

                    Dim count As Integer = Convert.ToInt32(cmd.ExecuteScalar())
                    Return count > 0
                End Using
            End Using

        Catch ex As Exception
            Return False
        End Try
    End Function


    ' OBTENER USUARIO POR EMAIL
    Public Function GetUser(email As String) As Usuario
        Dim usuarioObj As New Usuario()

        Try
            Using conn As New SqlConnection(ConnectionString)
                conn.Open()

                Dim sql As String =
                    "SELECT IdUsuario, NombreUsuario, Contrasena, Rol, Email, Activo
                     FROM Usuario WHERE Email=@Email"

                Using cmd As New SqlCommand(sql, conn)
                    cmd.Parameters.AddWithValue("@Email", email)

                    Using reader As SqlDataReader = cmd.ExecuteReader()
                        If reader.Read() Then
                            usuarioObj.IdUsuario = reader("IdUsuario")
                            usuarioObj.NombreUsuario = reader("NombreUsuario")
                            usuarioObj.Email = reader("Email")
                            usuarioObj.Rol = reader("Rol")
                            usuarioObj.Activo = reader("Activo")
                            Return usuarioObj
                        End If
                    End Using
                End Using
            End Using

        Catch ex As Exception
            Return Nothing
        End Try

        Return Nothing
    End Function


    ' OBTENER ID POR EMAIL
    Public Function ObtenerIdUsuarioPorEmail(email As String) As Integer
        Using conn As New SqlConnection(ConnectionString)
            Dim query As String = "SELECT IdUsuario FROM Usuario WHERE Email=@Email"

            Using cmd As New SqlCommand(query, conn)
                cmd.Parameters.AddWithValue("@Email", email)
                conn.Open()

                Dim result = cmd.ExecuteScalar()
                If result IsNot Nothing Then
                    Return Convert.ToInt32(result)
                End If
            End Using
        End Using

        Return 0
    End Function

    Public Function getCitasPorPaciente(idPaciente As Integer) As DataTable
        Dim dt As New DataTable()

        Dim sql As String = "SELECT 
                            c.IdCita,
                            d.Nombre AS Doctor,
                            c.FechaCita,
                            c.HoraCita,
                            c.Motivo
                         FROM Citas c
                         INNER JOIN Doctores d ON c.IdDoctor = d.IdDoctor
                         WHERE c.IdPaciente = @IdPaciente
                         ORDER BY c.FechaCita, c.HoraCita"

        Using conn As New SqlConnection(ConnectionString)
            Using cmd As New SqlCommand(sql, conn)
                cmd.Parameters.AddWithValue("@IdPaciente", idPaciente)
                Using da As New SqlDataAdapter(cmd)
                    da.Fill(dt)
                End Using
            End Using
        End Using

        Return dt
    End Function


End Class