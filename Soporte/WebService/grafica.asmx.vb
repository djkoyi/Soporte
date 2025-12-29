Imports System.Web.Services
Imports System.Web.Services.Protocols
Imports System.ComponentModel
Imports System.Data.SqlClient
Imports AjaxControlToolkit
Imports Newtonsoft.Json
Imports System.Web.Script.Serialization
' Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente.
<System.Web.Script.Services.ScriptService()>
<System.Web.Services.WebService(Namespace:="http://10.9.7.175")>
<System.Web.Services.WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)>
<ToolboxItem(False)>
Public Class grafica
    Inherits System.Web.Services.WebService
    <WebMethod()>
    Public Function GetPiechartData(ByVal año As Integer) As String
        Dim Temporales As New datosGraficos()
        Dim cs As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(cs)
            Dim cmd As New SqlCommand("sp_Consulta_DATOS_FECHAS_GRAFICAS_CONTEO", con)
            cmd.CommandType = CommandType.StoredProcedure
            Dim parameter As New SqlParameter()
            parameter.ParameterName = "@ano"
            parameter.Value = año
            cmd.Parameters.Add(parameter)
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                Temporales.enero = Convert.ToString(rdr("enero").ToString())
                Temporales.febrero = Convert.ToString(rdr("febrero").ToString())
                Temporales.marzo = Convert.ToString(rdr("marzo").ToString())
                Temporales.abril = Convert.ToString(rdr("abril").ToString())
                Temporales.mayo = Convert.ToString(rdr("mayo").ToString())
                Temporales.junio = Convert.ToString(rdr("junio").ToString())
                Temporales.julio = Convert.ToString(rdr("julio").ToString())
                Temporales.agosto = Convert.ToString(rdr("agosto").ToString())
                Temporales.septiembre = Convert.ToString(rdr("septiembre").ToString())
                Temporales.octubre = Convert.ToString(rdr("octubre").ToString())
                Temporales.noviembre = Convert.ToString(rdr("noviembre").ToString())
                Temporales.diciembre = Convert.ToString(rdr("diciembre").ToString())
            Loop
        End Using
        Dim dato As String
        dato = año
        Dim dataList As New List(Of GraphData) From
            {
                    New GraphData With {.month = dato + "-01", .Activos = Temporales.enero},
                    New GraphData With {.month = dato + "-02", .Activos = Temporales.febrero},
                    New GraphData With {.month = dato + "-03", .Activos = Temporales.marzo},
                    New GraphData With {.month = dato + "-04", .Activos = Temporales.abril},
                    New GraphData With {.month = dato + "-05", .Activos = Temporales.mayo},
                    New GraphData With {.month = dato + "-06", .Activos = Temporales.junio},
                    New GraphData With {.month = dato + "-07", .Activos = Temporales.julio},
                    New GraphData With {.month = dato + "-08", .Activos = Temporales.agosto},
                    New GraphData With {.month = dato + "-09", .Activos = Temporales.septiembre},
                    New GraphData With {.month = dato + "-10", .Activos = Temporales.octubre},
                    New GraphData With {.month = dato + "-11", .Activos = Temporales.noviembre},
                    New GraphData With {.month = dato + "-12", .Activos = Temporales.diciembre}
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