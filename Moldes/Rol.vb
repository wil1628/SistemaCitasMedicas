Public Class Role
    Private _idRol As Integer
    Private _nombreRol As String

    Public Sub New()
    End Sub

    Public Sub New(idRol As Integer, nombreRol As String)
        _idRol = idRol
        _nombreRol = nombreRol
    End Sub

    Public Property IdRol As Integer
        Get
            Return _idRol
        End Get
        Set(value As Integer)
            _idRol = value
        End Set
    End Property

    Public Property NombreRol As String
        Get
            Return _nombreRol
        End Get
        Set(value As String)
            _nombreRol = value
        End Set
    End Property
End Class
