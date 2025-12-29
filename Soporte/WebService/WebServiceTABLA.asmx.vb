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
Public Class WebServiceTABLA
    Inherits System.Web.Services.WebService
    <WebMethod>
    Public Shared Function GetPiechartData() As String
        'ByVal param1 As String
        Dim enero As String
        Dim febrero As String
        Dim marzo As String
        Dim abril As String
        Dim mayo As String
        Dim junio As String
        Dim julio As String
        Dim agostro As String
        Dim septeimbre As String
        Dim octubre As String
        Dim noviembre As String
        Dim diciembre As String
        Dim cs As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(cs)
            Dim cmd As New SqlCommand("sp_Consulta_DATOS_FECHAS_GRAFICAS_CONTEO", con)
            cmd.CommandType = CommandType.StoredProcedure
            Dim parameter As New SqlParameter()
            parameter.ParameterName = "@ano"
            parameter.Value = 2012
            cmd.Parameters.Add(parameter)
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                enero = Convert.ToString(rdr("enero").ToString())
                febrero = Convert.ToString(rdr("febrero").ToString())
                marzo = Convert.ToString(rdr("marzo").ToString())
                abril = Convert.ToString(rdr("abril").ToString())
                mayo = Convert.ToString(rdr("mayo").ToString())
                junio = Convert.ToString(rdr("junio").ToString())
                julio = Convert.ToString(rdr("julio").ToString())
                agostro = Convert.ToString(rdr("agosto").ToString())
                septeimbre = Convert.ToString(rdr("septiembre").ToString())
                octubre = Convert.ToString(rdr("octubre").ToString())
                noviembre = Convert.ToString(rdr("noviembre").ToString())
                diciembre = Convert.ToString(rdr("diciembre").ToString())
            Loop
        End Using
        Dim dataList As New List(Of GraphData) From
                {
                    New GraphData With {.month = "2014-01", .Activos = enero},
                    New GraphData With {.month = "2014-02", .Activos = febrero},
                    New GraphData With {.month = "2014-03", .Activos = marzo},
                    New GraphData With {.month = "2014-04", .Activos = abril},
                    New GraphData With {.month = "2014-05", .Activos = mayo},
                    New GraphData With {.month = "2014-06", .Activos = junio},
                    New GraphData With {.month = "2014-07", .Activos = julio},
                    New GraphData With {.month = "2014-08", .Activos = agostro},
                    New GraphData With {.month = "2014-09", .Activos = septeimbre},
                    New GraphData With {.month = "2014-10", .Activos = octubre},
                    New GraphData With {.month = "2014-11", .Activos = noviembre},
                    New GraphData With {.month = "2014-12", .Activos = diciembre}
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