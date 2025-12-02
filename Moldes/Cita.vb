Public Class Cita

    'Atributos
    Private _idCita As Integer
    Private _idPaciente As Integer
    Private _idDoctor As Integer
    Private _fechaCita As DateTime
    Private _horaCita As TimeSpan
    Private _motivo As String


    'Constructores
    Public Sub New(idCita As Integer, idPaciente As Integer, idDoctor As Integer, fechaCita As String, horaCita As TimeSpan, motivo As String)
        _idCita = idCita
        _idPaciente = idPaciente
        _idDoctor = idDoctor
        _fechaCita = fechaCita
        _horaCita = horaCita
        _motivo = motivo
    End Sub

    Public Sub New()
    End Sub

    'Propiedades
    Public Property IdCita As Integer
        Get
            Return _idCita
        End Get
        Set(value As Integer)
            _idCita = value
        End Set
    End Property

    Public Property IdPaciente As Integer
        Get
            Return _idPaciente
        End Get
        Set(value As Integer)
            _idPaciente = value
        End Set
    End Property

    Public Property IdDoctor As Integer
        Get
            Return _idDoctor
        End Get
        Set(value As Integer)
            _idDoctor = value
        End Set
    End Property

    Public Property FechaCita As Date
        Get
            Return _fechaCita
        End Get
        Set(value As Date)
            _fechaCita = value
        End Set
    End Property

    Public Property HoraCita As TimeSpan
        Get
            Return _horaCita
        End Get
        Set(value As TimeSpan)
            _horaCita = value
        End Set
    End Property

    Public Property Motivo As String
        Get
            Return _motivo
        End Get
        Set(value As String)
            _motivo = value
        End Set
    End Property
End Class
