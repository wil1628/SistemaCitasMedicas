Public Class Doctore

    'Atributos
    Private _idDoctor As String
    Private _nombre As String
    Private _apellido1 As String
    Private _apellido2 As String
    Private _especialidad As String


    'Contructores
    Public Sub New(idDoctor As String, nombre As String, apellido1 As String, apellido2 As String, especialidad As String)
        _idDoctor = idDoctor
        _nombre = nombre
        _apellido1 = apellido1
        _apellido2 = apellido2
        _especialidad = especialidad
    End Sub

    Public Sub New()

    End Sub

    'Propiedades
    Public Property IdDoctor As String
        Get
            Return _idDoctor
        End Get
        Set(value As String)
            _idDoctor = value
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

    Public Property Especialidad As String
        Get
            Return _especialidad
        End Get
        Set(value As String)
            _especialidad = value
        End Set
    End Property


End Class
