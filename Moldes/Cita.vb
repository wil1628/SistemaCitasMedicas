Public Class Cita

    'Atributos
    Private _idCita As Integer
    Private _idPaciente As Integer
    Private _idDoctor As String


    'Constructores
    Public Sub New(idCita As Integer, idPaciente As Integer, idDoctor As String)
        _idCita = idCita
        _idPaciente = idPaciente
        _idDoctor = idDoctor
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

    Public Property IdDoctor As String
        Get
            Return _idDoctor
        End Get
        Set(value As String)
            _idDoctor = value
        End Set
    End Property




End Class
