Imports System.Web.Services
Imports System.ComponentModel
Imports System.Web.Script.Serialization
Public Class index
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub
    <WebMethod>
    Public Shared Function GetPiechartData() As String
        Dim dataList As New List(Of GraphData) From {
                New GraphData With {.month = "2014-01", .Activos = "2666"},
                New GraphData With {.month = "2014-02", .Activos = "2778"},
                New GraphData With {.month = "2014-03", .Activos = "4912"},
                New GraphData With {.month = "2014-04", .Activos = "3767"},
                New GraphData With {.month = "2014-05", .Activos = "6810"},
                New GraphData With {.month = "2014-06", .Activos = "5670"},
                New GraphData With {.month = "2014-07", .Activos = "4620"},
                New GraphData With {.month = "2014-08", .Activos = "15073"},
                New GraphData With {.month = "2014-09", .Activos = "10687"},
                New GraphData With {.month = "2014-10", .Activos = "8432"},
                New GraphData With {.month = "2014-11", .Activos = "454"},
                New GraphData With {.month = "2014-12", .Activos = "42"}
        }
        Dim jsonSerializer = New JavaScriptSerializer()
        Dim data As String = jsonSerializer.Serialize(dataList)
        Return data
    End Function
    Private Class GraphData
        Public Property month() As String
        Public Property Activos() As String
    End Class

End Class