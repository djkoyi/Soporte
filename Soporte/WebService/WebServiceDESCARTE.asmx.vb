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
Public Class WebService
    Inherits System.Web.Services.WebService
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Public Property detailsBAL As Object

    <WebMethod()>
    Public Function GetProvincia(knownCategoryValues As String) As CascadingDropDownNameValue()
        Dim query As String = "exec sp_Consulta_Provincia"
        Dim countries As List(Of CascadingDropDownNameValue) = GetData(query)
        Return countries.ToArray()
    End Function

    <WebMethod()>
    Public Function GetUnidadEjecutora(knownCategoryValues As String) As CascadingDropDownNameValue()
        Dim country As String = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues)("ProvinciaId")
        Dim query As String = String.Format("exec sp_Consulta_UnidadEjecutora @ProvinciaId = {0}", country)
        Dim states As List(Of CascadingDropDownNameValue) = GetData(query)
        Return states.ToArray()
    End Function

    <WebMethod()>
    Public Function Getdepartamento(knownCategoryValues As String) As CascadingDropDownNameValue()
        Dim state As String = CascadingDropDown.ParseKnownCategoryValuesString(knownCategoryValues)("ueId")
        Dim query As String = String.Format("exec SP_CONSULTAR_Provincia_Departamento @ueId = {0}", state)

        Dim cities As List(Of CascadingDropDownNameValue) = GetData(query)
        Return cities.ToArray()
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
                     .value = reader(1).ToString()
                    })
                End While
                reader.Close()
                con.Close()
                Return values
            End Using
        End Using
    End Function

    'METODOS DE CONSULTA DE ACTIVOS Y SU CRUD

    <WebMethod>
    Public Function InsertDetail(ByVal PersonName As String, ByVal PersonCity As String) As Integer
        Dim retRecord As Integer = 0
        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ConnectionString)
            Using cmd As New SqlCommand("InsertDetail", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("PersonName", SqlDbType.VarChar, 100).Value = PersonName
                cmd.Parameters.Add("PersonCity", SqlDbType.VarChar, 100).Value = PersonCity
                If con.State <> ConnectionState.Open Then
                    con.Open()
                End If
                retRecord = cmd.ExecuteNonQuery()
            End Using

        End Using
        Return retRecord
    End Function
    <WebMethod>
    Public Function UpdateDetail(ByVal PersonID As Integer, ByVal PersonName As String, ByVal PersonCity As String) As Integer
        Dim retRecord As Integer = 0
        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ConnectionString)
            Using cmd As New SqlCommand("UpdateDetail", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("PersonID", SqlDbType.VarChar, 100).Value = PersonID
                cmd.Parameters.Add("PersonName", SqlDbType.VarChar, 100).Value = PersonName
                cmd.Parameters.Add("PersonCity", SqlDbType.VarChar, 100).Value = PersonCity
                If con.State <> ConnectionState.Open Then
                    con.Open()
                End If
                retRecord = cmd.ExecuteNonQuery()
            End Using

        End Using
        Return retRecord
    End Function
    <WebMethod>
    Public Function DeleteRecord(ByVal PersonID As Integer) As Integer
        Dim Rowupdate As Integer = 0
        Using con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ConnectionString)
            Using cmd As New SqlCommand("DeleteDetialByID", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.Add("PersonID", SqlDbType.Int).Value = PersonID
                If con.State <> ConnectionState.Open Then
                    con.Open()
                End If
                Rowupdate = cmd.ExecuteNonQuery()
                If con.State = ConnectionState.Open Then
                    con.Close()
                End If
            End Using

        End Using
        Return Rowupdate
    End Function
    <WebMethod>
    Public Function GetDatosActivos(ByVal activo As String) As DATOSGLOBALES
        Dim Temporales As New DATOSGLOBALES()

        Dim cs As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(cs)
            Dim cmd As New SqlCommand("sp_Consulta_Detalle_activos_DESCARTE", con)
            cmd.CommandType = CommandType.StoredProcedure

            Dim parameter As New SqlParameter()
            parameter.ParameterName = "@activo"
            parameter.Value = activo

            cmd.Parameters.Add(parameter)
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                Temporales.numero = rdr("numero").ToString()
                Temporales.descripcion = rdr("descripcion").ToString()
                Temporales.marca = rdr("marca").ToString()
                Temporales.serie = rdr("serie").ToString()
                Temporales.modelo = rdr("modelo").ToString()
                Temporales.ESTADO1 = rdr("jefedesoporte").ToString()
                Temporales.ESTADO11 = "Jefe de Soporte " + rdr("jefedesoporte").ToString() + " con registro " + rdr("numero").ToString() + " con fecha " + rdr("fecha").ToString()
            Loop
        End Using

        Return Temporales
    End Function
    <WebMethod>
    Public Function GetDatosDescartes(ByVal numero As Integer) As descarteDATOSGLOBALES
        Dim Temporales As New descarteDATOSGLOBALES()

        Dim cs As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(cs)
            Dim cmd As New SqlCommand("sp_Consulta_descarte_Editar", con)
            cmd.CommandType = CommandType.StoredProcedure

            Dim parameter As New SqlParameter()
            parameter.ParameterName = "@numero"
            parameter.Value = numero

            cmd.Parameters.Add(parameter)
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()

                Temporales.descarte = rdr("descarte").ToString()
                Temporales.venta = rdr("venta").ToString()
                Temporales.provincia = rdr("provincia").ToString()
                Temporales.unidadejec = rdr("ue").ToString()
                Temporales.departamento = rdr("departamento").ToString()
                Temporales.fecha = rdr("fecha").ToString()


                Temporales.activo1 = rdr("activo1").ToString()
                Temporales.activo2 = rdr("activo2").ToString()
                Temporales.activo3 = rdr("activo3").ToString()
                Temporales.activo4 = rdr("activo4").ToString()
                Temporales.activo5 = rdr("activo5").ToString()

                Temporales.Descripcion1 = rdr("descripion1").ToString()
                Temporales.Descripcion2 = rdr("descripion2").ToString()
                Temporales.Descripcion3 = rdr("descripion3").ToString()
                Temporales.Descripcion4 = rdr("descripion4").ToString()
                Temporales.Descripcion5 = rdr("descripion5").ToString()

                Temporales.marca1 = rdr("marca1").ToString()
                Temporales.marca2 = rdr("marca2").ToString()
                Temporales.marca3 = rdr("marca3").ToString()
                Temporales.marca4 = rdr("marca4").ToString()
                Temporales.marca5 = rdr("marca5").ToString()

                Temporales.serie1 = rdr("serie1").ToString()
                Temporales.serie2 = rdr("serie2").ToString()
                Temporales.serie3 = rdr("serie3").ToString()
                Temporales.serie4 = rdr("serie4").ToString()
                Temporales.serie5 = rdr("serie5").ToString()

                Temporales.modelo1 = rdr("modelo1").ToString()
                Temporales.modelo2 = rdr("modelo2").ToString()
                Temporales.modelo3 = rdr("modelo3").ToString()
                Temporales.modelo4 = rdr("modelo4").ToString()
                Temporales.modelo5 = rdr("modelo5").ToString()

                Temporales.jefedepartamento = rdr("jefedepartamento").ToString()
                Temporales.jefedesoporte = rdr("jefedesoporte").ToString()
                Temporales.jefeunidadejecut = rdr("jefeunidadejecut").ToString()
                Temporales.directorinsti = rdr("directorinsti").ToString()
            Loop
        End Using

        Return Temporales
    End Function
    <WebMethod>
    Public Sub InsertarActivos(ByVal act As DATOSGLOBALES)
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
                    .ParameterName = "@marca",
                    .Value = act.marca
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
            con.Open()
            cmd.ExecuteNonQuery()
        End Using
    End Sub
    <WebMethod>
    Public Sub Insertar_up_Descarte(ByVal act As descarteDATOSGLOBALES)
        Dim CS As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("SP_Insert_Update_Descarte", con)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@numero",
                    .Value = act.numero
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descarte",
                    .Value = act.descarte
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@venta",
                    .Value = act.venta
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@provincia",
                    .Value = act.provincia
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@unidadejec",
                    .Value = act.unidadejec
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@departamento",
                    .Value = act.departamento
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@fecha",
                    .Value = act.fecha
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo1",
                    .Value = act.activo1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo2",
                    .Value = act.activo2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo3",
                    .Value = act.activo3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo4",
                    .Value = act.activo4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo5",
                    .Value = act.activo5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion1",
                    .Value = act.Descripcion1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion2",
                    .Value = act.Descripcion2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion3",
                    .Value = act.Descripcion3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion4",
                    .Value = act.Descripcion4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion5",
                    .Value = act.Descripcion5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca1",
                    .Value = act.marca1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca2",
                    .Value = act.marca2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca3",
                    .Value = act.marca3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca4",
                    .Value = act.marca4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca5",
                    .Value = act.marca5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie1",
                    .Value = act.serie1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie2",
                    .Value = act.serie2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie3",
                    .Value = act.serie3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie4",
                    .Value = act.serie4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie5",
                    .Value = act.serie5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo1",
                    .Value = act.modelo1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo2",
                    .Value = act.modelo2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo3",
                    .Value = act.modelo3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo4",
                    .Value = act.modelo4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo5",
                    .Value = act.modelo5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@jefedepartamento",
                    .Value = act.jefedepartamento
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@jefedesoporte",
                    .Value = act.jefedesoporte
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@jefeunidadejecut",
                    .Value = act.jefeunidadejecut
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@directorinsti",
                    .Value = act.directorinsti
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
    Public Sub EditarDescarte(ByVal act As descarteDATOSGLOBALES)
        Dim CS As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("SP_UPDATE_descarte", con)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@numero",
                    .Value = act.numero
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@fecha",
                    .Value = act.fecha
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo1",
                    .Value = act.activo1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo2",
                    .Value = act.activo2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo3",
                    .Value = act.activo3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo4",
                    .Value = act.activo4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@activo5",
                    .Value = act.activo5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion1",
                    .Value = act.Descripcion1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion2",
                    .Value = act.Descripcion2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion3",
                    .Value = act.Descripcion3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion4",
                    .Value = act.Descripcion4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@descripion5",
                    .Value = act.Descripcion5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca1",
                    .Value = act.marca1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca2",
                    .Value = act.marca2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca3",
                    .Value = act.marca3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca4",
                    .Value = act.marca4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@marca5",
                    .Value = act.marca5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie1",
                    .Value = act.serie1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie2",
                    .Value = act.serie2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie3",
                    .Value = act.serie3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie4",
                    .Value = act.serie4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@serie5",
                    .Value = act.serie5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo1",
                    .Value = act.modelo1
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo2",
                    .Value = act.modelo2
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo3",
                    .Value = act.modelo3
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo4",
                    .Value = act.modelo4
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@modelo5",
                    .Value = act.modelo5
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@jefedepartamento",
                    .Value = act.jefedepartamento
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@jefedesoporte",
                    .Value = act.jefedesoporte
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@jefeunidadejecut",
                    .Value = act.jefeunidadejecut
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@directorinsti",
                    .Value = act.directorinsti
                })
            'cmd.Parameters.Add(New SqlParameter() With {
            '        .ParameterName = "@UserID",
            '        .Value = act.UserID
            '    })
            con.Open()
            cmd.ExecuteNonQuery()
        End Using
    End Sub
    <WebMethod>
    Public Sub Getnumerodedescartes()
        Dim listdescarte As New List(Of descarteDATOSGLOBALES)()
        Dim CS As String = ConfigurationManager.ConnectionStrings("default").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("sp_Consulta_TOTAL_descarte_Conteo", con)
            cmd.CommandType = CommandType.StoredProcedure
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                Dim descart As New descarteDATOSGLOBALES()
                descart.numero = rdr("numero").ToString()
                listdescarte.Add(descart)
            Loop
        End Using
        Dim js As New JavaScriptSerializer()
        Context.Response.Write(js.Serialize(listdescarte))
    End Sub
End Class