Public Class Paciente

    'Atributos
    Private _idPaciente As Integer
    Private _nombre As String
    Private _apellido1 As String
    Private _apellido2 As String
    Private _correo As String
    Private _telefono As String
    Private _direccion As String
    Private _idUsuario As Integer

    'Constructores
    Public Sub New(idPaciente As Integer, nombre As String, apellido1 As String, apellido2 As String, correo As String, telefono As String, direccion As String, idUsuario As Integer)
        Me.IdPaciente = idPaciente
        _nombre = nombre
        _apellido1 = apellido1
        _apellido2 = apellido2
        _correo = correo
        _telefono = telefono
        _direccion = direccion
        _idUsuario = idUsuario
    End Sub

    Public Sub New()

    End Sub

    'Propiedades
    Public Property IdPaciente As Integer
        Get
            Return _idPaciente
        End Get
        Set(value As Integer)
            _idPaciente = value
        End Set
    End Property

    Public Property Nombre As String
        Get
            Return _nombre
        End Get
        Set(value As String)
            _nombre = value
        End Set
    End Property

    Public Property Apellido1 As String
        Get
            Return _apellido1
        End Get
        Set(value As String)
            _apellido1 = value
        End Set
    End Property

    Public Property Apellido2 As String
        Get
            Return _apellido2
        End Get
        Set(value As String)
            _apellido2 = value
        End Set
    End Property

    Public Property Correo As String
        Get
            Return _correo
        End Get
        Set(value As String)
            _correo = value
        End Set
    End Property

    Public Property Telefono As String
        Get
            Return _telefono
        End Get
        Set(value As String)
            _telefono = value
        End Set
    End Property

    Public Property Direccion As String
        Get
            Return _direccion
        End Get
        Set(value As String)
            _direccion = value
        End Set
    End Property
    Public Property IdUsuario As Integer
        Get
            Return _idUsuario
        End Get
        Set(value As Integer)
            _idUsuario = value
        End Set
    End Property
End Class
