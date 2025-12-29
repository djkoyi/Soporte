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
Public Class WebServiceACTIVOS
    Inherits System.Web.Services.WebService
    <WebMethod()>
    Public Function GetAÑOS(knownCategoryValues As String) As CascadingDropDownNameValue()
        Dim query As String = "exec sp_Consulta_EQUIPO_FECHAS_REGISTRO"
        Dim countries As List(Of CascadingDropDownNameValue) = GetData(query)
        Return countries.ToArray()
    End Function
    <WebMethod()>
    Public Function Get_Descripcion(knownCategoryValues As String) As CascadingDropDownNameValue()
        Dim query As String = "exec sp_Consulta_Descripcion"
        Dim countries As List(Of CascadingDropDownNameValue) = GetData(query)
        Return countries.ToArray()
    End Function
    <WebMethod()>
    Public Function Get_marca(knownCategoryValues As String) As CascadingDropDownNameValue()
        Dim query As String = "exec sp_Consulta_marcas"
        Dim countries As List(Of CascadingDropDownNameValue) = GetData(query)
        Return countries.ToArray()
    End Function
    <WebMethod()>
    Private Function GetData(query As String) As List(Of CascadingDropDownNameValue)
        Dim conString As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Dim cmd As New SqlCommand(query)
        Dim values As New List(Of CascadingDropDownNameValue)()
        Using con As New SqlConnection(conString)
            con.Open()
            cmd.Connection = con
            Using reader As SqlDataReader = cmd.ExecuteReader()
                While reader.Read()
                    values.Add(New CascadingDropDownNameValue() With {
                     .name = reader(0).ToString(),
                     .value = reader(0).ToString()
                    })
                End While
                reader.Close()
                con.Close()
                Return values
            End Using
        End Using
    End Function
    <WebMethod>
    Public Sub InsertarActvios(ByVal act As DatosGlobalesActivos)
        Dim CS As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("SP_GUARDAR_Activos", con)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo",
                    .Value = act.activo
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripcion",
                    .Value = act.descripcion
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca",
                    .Value = act.marca
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo",
                    .Value = act.modelo
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie",
                    .Value = act.serie
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@estado",
                    .Value = act.estado
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@fecha_instalacion",
                    .Value = act.fecha_instalacion
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@fecha_adquisicion",
                    .Value = act.fecha_adquisicion
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@provincia",
                    .Value = act.provincia
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@unidadpertenece",
                    .Value = act.unidadpertenece
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@pertenecepartamento",
                    .Value = act.pertenecepartamento
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@SistemOperativo",
                    .Value = act.SistemOperativo
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@observaciones",
                    .Value = act.observaciones
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@UserID",
                    .Value = act.UserID
                })
            con.Open()
            cmd.ExecuteNonQuery()
        End Using
    End Sub
    <WebMethod>
    Public Sub GetnumerodeEquipos()
        Dim listdescarte As New List(Of DatosGlobalesActivos)()
        Dim CS As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("sp_Consulta_TOTAL_equipos_Conteo", con)
            cmd.CommandType = CommandType.StoredProcedure
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                Dim descart As New DatosGlobalesActivos()
                descart.numero = rdr("numero").ToString()
                listdescarte.Add(descart)
            Loop
        End Using
        Dim js As New JavaScriptSerializer()
        Context.Response.Write(js.Serialize(listdescarte))
    End Sub
End Class