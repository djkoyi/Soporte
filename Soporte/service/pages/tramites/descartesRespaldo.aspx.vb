Imports System.Data.SqlClient
Imports CrystalDecisions.CrystalReports.Engine
Public Class descartesRespaldo
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Private con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ToString())
#Region "funciones DE llamado"
    'Public Sub MostrarProvincia()
    '    Try
    '        Me.provincia.DataSource = ObjConsulta.MostraDatos("sp_Consulta_Provincia").Tables(0)
    '        Me.provincia.DataTextField = "Provincia"
    '        Me.provincia.DataValueField = "Provincia"
    '        Me.provincia.SelectedIndex = 0
    '        Me.provincia.DataBind()
    '    Catch ex As Exception

    '    End Try

    'End Sub
    'Public Sub MostrarUnidadEjecutora()
    '    Try
    '        Me.TbxUnidadEjec.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_Provincia_Unidad", provincia.Text).Tables(0)
    '        Me.TbxUnidadEjec.DataTextField = "UnidadEjecutora"
    '        Me.TbxUnidadEjec.DataValueField = "UnidadEjecutora"
    '        Me.TbxUnidadEjec.SelectedIndex = 0
    '        Me.TbxUnidadEjec.DataBind()
    '    Catch ex As Exception

    '    End Try

    'End Sub
    'Public Sub Mostrardepartamento()
    '    Try
    '        Me.Departamentocbx.DataSource = ObjConsulta.MostraDatos("SP_CONSULTAR_Provincia_Departamento", TbxUnidadEjec.Text).Tables(0)
    '        Me.Departamentocbx.DataTextField = "departamento"
    '        Me.Departamentocbx.DataValueField = "departamento"
    '        Me.Departamentocbx.SelectedIndex = 0
    '        Me.Departamentocbx.DataBind()
    '    Catch ex As Exception
    '        Me.Departamentocbx.DataSource = vbEmpty
    '    End Try

    'End Sub
    Public Sub ACTIVO1Metodo()
        Try
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_Detalle_activos", activo1.Text.Trim).Tables(0)
            Descripcion1.Text = Convert.ToString(Tbl.Rows(0).Item("descripcion").ToString())
            Marca1.Text = Convert.ToString(Tbl.Rows(0).Item("marca").ToString())
            Modelo1.Text = Convert.ToString(Tbl.Rows(0).Item("modelo").ToString())
            serie1.Text = Convert.ToString(Tbl.Rows(0).Item("serie").ToString())
        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & activo1.Text & "');", True)
            limpiarActivo1.Visible = False
        End Try

    End Sub
    Public Sub ACTIVO2Metodo()
        Try
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_Detalle_activos", activo2.Text.Trim).Tables(0)
            Descripcion2.Text = Convert.ToString(Tbl.Rows(0).Item("descripcion").ToString())
            Marca2.Text = Convert.ToString(Tbl.Rows(0).Item("marca"))
            Modelo2.Text = Convert.ToString(Tbl.Rows(0).Item("modelo"))
            serie2.Text = Convert.ToString(Tbl.Rows(0).Item("serie").ToString())
        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & activo2.Text & "');", True)
            limpiarActivo2.Visible = False
        End Try

    End Sub
    Public Sub ACTIVO3Metodo()
        Try
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_Detalle_activos", activo3.Text.Trim).Tables(0)
            Descripcion3.Text = Convert.ToString(Tbl.Rows(0).Item("descripcion").ToString())
            Marca3.Text = Convert.ToString(Tbl.Rows(0).Item("marca"))
            Modelo3.Text = Convert.ToString(Tbl.Rows(0).Item("modelo"))
            serie3.Text = Convert.ToString(Tbl.Rows(0).Item("serie").ToString())
        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & activo3.Text & "');", True)
            limpiarActivo3.Visible = False
        End Try

    End Sub
    Public Sub ACTIVO4Metodo()
        Try
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_Detalle_activos", activo4.Text.Trim).Tables(0)
            Descripcion4.Text = Convert.ToString(Tbl.Rows(0).Item("descripcion").ToString())
            Marca4.Text = Convert.ToString(Tbl.Rows(0).Item("marca"))
            Modelo4.Text = Convert.ToString(Tbl.Rows(0).Item("modelo"))
            serie4.Text = Convert.ToString(Tbl.Rows(0).Item("serie").ToString())
        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & activo4.Text & "');", True)
            limpiarActivo4.Visible = False
        End Try

    End Sub
    Public Sub ACTIVO5Metodo()
        Try
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_Detalle_activos", activo5.Text.Trim).Tables(0)
            Descripcion5.Text = Convert.ToString(Tbl.Rows(0).Item("descripcion").ToString())
            Marca5.Text = Convert.ToString(Tbl.Rows(0).Item("marca"))
            Modelo5.Text = Convert.ToString(Tbl.Rows(0).Item("modelo"))
            serie5.Text = Convert.ToString(Tbl.Rows(0).Item("serie").ToString())
        Catch ex As Exception
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & activo5.Text & "');", True)
            limpiarActivo5.Visible = False
        End Try

    End Sub

#End Region
#Region "limpiar"
    Public Sub BusquedaActivo1()
        activo1.Text = ""
        Descripcion1.Text = ""
        Marca1.Text = ""
        Modelo1.Text = ""
        serie1.Text = ""
        If activo1.Text = "" Then
            limpiarActivo1.Visible = False
        End If
    End Sub
    Public Sub BusquedaActivo2()
        activo2.Text = ""
        Descripcion2.Text = ""
        Marca2.Text = ""
        Modelo2.Text = ""
        serie2.Text = ""
        If activo2.Text = "" Then
            limpiarActivo2.Visible = False
        End If
    End Sub
    Public Sub BusquedaActivo3()
        activo3.Text = ""
        Descripcion3.Text = ""
        Marca3.Text = ""
        Modelo3.Text = ""
        serie3.Text = ""
        If activo3.Text = "" Then
            limpiarActivo3.Visible = False
        End If
    End Sub
    Public Sub BusquedaActivo4()
        activo4.Text = ""
        Descripcion4.Text = ""
        Marca4.Text = ""
        Modelo4.Text = ""
        serie4.Text = ""
        If activo4.Text = "" Then
            limpiarActivo4.Visible = False
        End If
    End Sub
    Public Sub BusquedaActivo5()
        activo5.Text = ""
        Descripcion5.Text = ""
        Marca5.Text = ""
        Modelo5.Text = ""
        serie5.Text = ""
        If activo5.Text = "" Then
            limpiarActivo5.Visible = False
        End If
    End Sub
#End Region
#Region "Controles"
    Public Sub LimpiarControles()
        TxtBuscActivo2.Text = String.Empty
        datepicker.Text = String.Empty
        activo1.Text = String.Empty
        activo2.Text = String.Empty
        activo3.Text = String.Empty
        activo4.Text = String.Empty
        activo5.Text = String.Empty
        Descripcion1.Text = String.Empty
        Descripcion2.Text = String.Empty
        Descripcion3.Text = String.Empty
        Descripcion4.Text = String.Empty
        Descripcion5.Text = String.Empty
        Marca1.Text = String.Empty
        Marca2.Text = String.Empty
        Marca3.Text = String.Empty
        Marca4.Text = String.Empty
        Marca5.Text = String.Empty
        serie1.Text = String.Empty
        serie2.Text = String.Empty
        serie3.Text = String.Empty
        serie4.Text = String.Empty
        serie5.Text = String.Empty
        Modelo1.Text = String.Empty
        Modelo2.Text = String.Empty
        Modelo3.Text = String.Empty
        Modelo4.Text = String.Empty
        Modelo5.Text = String.Empty


        jefedeparTextBox1.Text = String.Empty
        jefedeunidadejecutoraTextBox1.Text = String.Empty
        jefedireccionTextBox1.Text = String.Empty
        jefedepartinfoTextBox1.Text = String.Empty
        'provincia.DataSource = Nothing
        'TbxUnidadEjec.DataSource = Nothing
        'Departamentocbx.DataSource = Nothing
    End Sub
    Private Sub MOSTRAR_Activos()
        Dim mayo1Descar As String
        Dim mayo1venta As String
        Try
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_descarte", TxtBuscActivo2.Text).Tables(0)
            txtcodigo.Text = TblDet.Rows(0).Item("numero").ToString
            MsjConteo.Text = "El Código del Descarte es "
            MSJConteo2.Text = " ServerVeraguas"

            'provincia.sel = TblDet.Rows(0).Item("provincia").ToString

            'TbxUnidadEjec.SelectedIndex = TblDet.Rows(0).Item("unidadejec").ToString

            'Departamentocbx.SelectedIndex = TblDet.Rows(0).Item("departamento").ToString

            txtcodigo.Text = TblDet.Rows(0).Item("numero").ToString

            mayo1Descar = TblDet.Rows(0).Item("descarte").ToString

            If mayo1Descar <> "" Then

                CheckBoxDescarte.Checked = True
            Else
                CheckBoxDescarte.Checked = False

            End If

            mayo1venta = TblDet.Rows(0).Item("venta").ToString


            If mayo1Descar <> "" Then

                CheckBoxVenta.Checked = False
            Else
                CheckBoxVenta.Checked = True

            End If

            datepicker.Text = TblDet.Rows(0).Item("fecha").ToString
            activo1.Text = TblDet.Rows(0).Item("activo1").ToString
            activo2.Text = TblDet.Rows(0).Item("activo2").ToString
            activo3.Text = TblDet.Rows(0).Item("activo3").ToString
            activo4.Text = TblDet.Rows(0).Item("activo4").ToString
            activo5.Text = TblDet.Rows(0).Item("activo5").ToString
            Descripcion1.Text = TblDet.Rows(0).Item("descripion1").ToString
            Descripcion2.Text = TblDet.Rows(0).Item("descripion2").ToString
            Descripcion3.Text = TblDet.Rows(0).Item("descripion3").ToString
            Descripcion4.Text = TblDet.Rows(0).Item("descripion4").ToString
            Descripcion5.Text = TblDet.Rows(0).Item("descripion5").ToString
            Marca1.Text = TblDet.Rows(0).Item("marca1").ToString
            Marca2.Text = TblDet.Rows(0).Item("marca2").ToString
            Marca3.Text = TblDet.Rows(0).Item("marca3").ToString
            Marca4.Text = TblDet.Rows(0).Item("marca4").ToString
            Marca5.Text = TblDet.Rows(0).Item("marca5").ToString
            serie1.Text = TblDet.Rows(0).Item("serie1").ToString
            serie2.Text = TblDet.Rows(0).Item("serie2").ToString
            serie3.Text = TblDet.Rows(0).Item("serie3").ToString
            serie4.Text = TblDet.Rows(0).Item("serie4").ToString
            serie5.Text = TblDet.Rows(0).Item("serie5").ToString
            Modelo1.Text = TblDet.Rows(0).Item("modelo1").ToString
            Modelo2.Text = TblDet.Rows(0).Item("modelo2").ToString
            Modelo3.Text = TblDet.Rows(0).Item("modelo3").ToString
            Modelo4.Text = TblDet.Rows(0).Item("modelo4").ToString
            Modelo5.Text = TblDet.Rows(0).Item("modelo5").ToString

            jefedeparTextBox1.Text = TblDet.Rows(0).Item("jefedepartamento").ToString
            jefedepartinfoTextBox1.Text = TblDet.Rows(0).Item("jefedesoporte").ToString
            jefedeunidadejecutoraTextBox1.Text = TblDet.Rows(0).Item("jefeunidadejecut").ToString
            jefedireccionTextBox1.Text = TblDet.Rows(0).Item("directorinsti").ToString

            If activo2.Text <> "" Then
                linea2.Visible = True
            End If
            If activo3.Text <> "" Then
                linea3.Visible = True
            End If
            If activo4.Text <> "" Then
                linea4.Visible = True
            End If
            If activo5.Text <> "" Then
                linea5.Visible = True
            End If
        Catch ex As Exception

            'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & TxtBuscActivo2.Text & "');", True)
            AlertaErrorDIV.Visible = True
            AlertaAFError.InnerText = "No Existen registros del Activo: " & TxtBuscActivo2.Text
            LimpiarControles()
        End Try
    End Sub
#End Region
#Region "CRUED"
    Private Sub Conteo()
        Dim ca As String
        Dim t As Integer
        Tbl = ObjConsulta.MostraDatos("sp_autoGenera_descarte").Tables(0)
        t = Tbl.Rows.Count
        ca = t
        Me.txtcodigo.Text = ca
        MsjConteo.Text = "Existen Actualmente"
        MSJConteo2.Text = "Evaluaciones"
    End Sub
    Private Sub autogenera()
        Dim ca As String
        Dim t As Integer
        Tbl = ObjConsulta.MostraDatos("sp_autoGenera_descarte").Tables(0)
        t = Tbl.Rows.Count
        ca = t + 1
        Me.txtcodigo.Text = ca
        MsjConteo.Text = "Descarte nueva numero "
        MSJConteo2.Text = "por Registrar"
    End Sub
    Private Sub limpiarActivo()
        limpiarActivo1.Visible = False
        limpiarActivo2.Visible = False
        limpiarActivo3.Visible = False
        limpiarActivo4.Visible = False
        limpiarActivo5.Visible = False
    End Sub
    Protected Sub tbnguardar_Click(sender As Object, e As EventArgs) Handles tbnguardar.Click
        Dim cambio As Integer
        Try
            If activo1.Text = "" Then
                ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Debe llenar los campos para poder Registrarlo. " & "');", True)
                cambio = 0
                Exit Sub
            ElseIf activo1.Text <> "" Then

                If CheckBoxVenta.Checked = True Then
                    CheckBoxVenta.Text = "X"
                Else
                    CheckBoxVenta.Text = ""
                End If

                If CheckBoxDescarte.Checked = True Then
                    CheckBoxDescarte.Text = "X"
                Else
                    CheckBoxDescarte.Text = ""
                End If
                autogenera()
                Session("IDdescarte") = txtcodigo.Text
                objQuery.AgregarDatos("SP_GUARDAR_descarte",
                              txtcodigo.Text,
                              CheckBoxDescarte.Text,
                              CheckBoxVenta.Text,
                              provincia.Text,
                              TbxUnidadEjec.Text,
                              Departamentocbx.Text,
                              datepicker.Text.ToString,
                              activo1.Text,
                              activo2.Text,
                              activo3.Text,
                              activo4.Text,
                              activo5.Text,
                              Descripcion1.Text,
                              Descripcion2.Text,
                              Descripcion3.Text,
                              Descripcion4.Text,
                              Descripcion5.Text,
                              Marca1.Text,
                              Marca2.Text,
                              Marca3.Text,
                              Marca4.Text,
                              Marca5.Text,
                              serie1.Text,
                              serie2.Text,
                              serie3.Text,
                              serie4.Text,
                              serie5.Text,
                              Modelo1.Text,
                              Modelo2.Text,
                              Modelo3.Text,
                              Modelo4.Text,
                              Modelo5.Text,
                              jefedeparTextBox1.Text,
                              jefedepartinfoTextBox1.Text,
                              jefedeunidadejecutoraTextBox1.Text,
                              jefedireccionTextBox1.Text)

                CheckBoxDescarte.Text = "Descarte"
                CheckBoxVenta.Text = "Venta"
                CheckBoxDescarte.Checked = False
                CheckBoxVenta.Checked = False

                LimpiarControles()
                limpiarActivo()
                ALERTAS_DESACTIVADOS()
                ClientScript.RegisterClientScriptBlock(Me.GetType(), "printDesc", "window.open('DescarteReporte.aspx', '_blank');", True)
                'Response.Redirect("DescarteReporte.aspx", True)
                AlertaCorrectoDIV.Visible = True
                AlertaAFcorrecto.InnerText = "¡Guardado Correctamente!"
                'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Guardado Correctamente! " & "');", True)

                LimpiarControles()

            End If
        Catch Ex As SqlException
            'Dim cadena As String
            'Dim resultado As String
            'Dim contar As String
            'Dim valor As Integer
            'contar = CStr(Len(Ex.Message)) - 1
            'cadena = Ex.Message
            AlertaDIV.Visible = True
            'valor = contar - 128
            'If cadena.Length > contar Then
            '    resultado = cadena.Substring(128, valor)
            'End If
            sjServert.InnerText = Ex.Message
            'resultado.ToString()
        End Try
    End Sub
#End Region
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Bloqueo()
            Conteo()
            '  MostrarProvincia()
            linea2.Visible = False
            linea3.Visible = False
            linea4.Visible = False
            linea5.Visible = False
            ALERTAS_DESACTIVADOS()
        End If
    End Sub
    'Protected Sub provincia_SelectedIndexChanged(sender As Object, e As EventArgs) Handles provincia.SelectedIndexChanged
    '    MostrarUnidadEjecutora()
    'End Sub
    'Protected Sub TbxUnidadEjec_SelectedIndexChanged(sender As Object, e As EventArgs) Handles TbxUnidadEjec.SelectedIndexChanged
    '    Mostrardepartamento()
    'End Sub
#Region "BUSCAR ACTIVOS BOTON"
    Protected Sub buscarActivo1_Click(sender As Object, e As EventArgs) Handles buscarActivo1.Click
        If activo1.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
        ElseIf activo1.Text <> "" Then
            ACTIVO1Metodo()
            limpiarActivo1.Visible = True

        End If
    End Sub
    Protected Sub buscarActivo2_Click(sender As Object, e As EventArgs) Handles buscarActivo2.Click
        If activo2.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
        ElseIf activo2.Text <> "" Then
            ACTIVO2Metodo()
            limpiarActivo2.Visible = True
        End If
    End Sub
    Protected Sub buscarActivo3_Click(sender As Object, e As EventArgs) Handles buscarActivo3.Click
        If activo3.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
        ElseIf activo3.Text <> "" Then
            ACTIVO3Metodo()
            limpiarActivo3.Visible = True
        End If
    End Sub
    Protected Sub buscarActivo4_Click(sender As Object, e As EventArgs) Handles buscarActivo4.Click
        If activo4.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
        ElseIf activo4.Text <> "" Then
            ACTIVO4Metodo()
            limpiarActivo4.Visible = True
        End If
    End Sub
    Protected Sub buscarActivo5_Click(sender As Object, e As EventArgs) Handles buscarActivo5.Click
        If activo5.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
        ElseIf activo5.Text <> "" Then
            ACTIVO5Metodo()
            limpiarActivo5.Visible = True
        End If
    End Sub
#End Region
#Region "LIMPIAR BOTON "
    Protected Sub limpiarActivo1_Click(sender As Object, e As EventArgs) Handles limpiarActivo1.Click
        BusquedaActivo1()
    End Sub
    Protected Sub limpiarActivo2_Click(sender As Object, e As EventArgs) Handles limpiarActivo2.Click
        BusquedaActivo2()
    End Sub
    Protected Sub limpiarActivo3_Click(sender As Object, e As EventArgs) Handles limpiarActivo3.Click
        BusquedaActivo3()
    End Sub
    Protected Sub limpiarActivo4_Click(sender As Object, e As EventArgs) Handles limpiarActivo4.Click
        BusquedaActivo4()
    End Sub
    Protected Sub limpiarActivo5_Click(sender As Object, e As EventArgs) Handles limpiarActivo5.Click
        BusquedaActivo5()
    End Sub
#End Region
#Region "BLOQUEO y desbloqueos"
    Private Sub Bloqueo()
        datepicker.Enabled = False
        activo1.Enabled = False
        activo2.Enabled = False
        activo3.Enabled = False
        activo4.Enabled = False
        activo5.Enabled = False
        Descripcion1.Enabled = False
        Descripcion2.Enabled = False
        Descripcion3.Enabled = False
        Descripcion4.Enabled = False
        Descripcion5.Enabled = False
        Marca1.Enabled = False
        Marca2.Enabled = False
        Marca3.Enabled = False
        Marca4.Enabled = False
        Marca5.Enabled = False
        serie1.Enabled = False
        serie2.Enabled = False
        serie3.Enabled = False
        serie4.Enabled = False
        serie5.Enabled = False
        Modelo1.Enabled = False
        Modelo2.Enabled = False
        Modelo3.Enabled = False
        Modelo4.Enabled = False
        Modelo5.Enabled = False


        jefedeparTextBox1.Enabled = False
        jefedeunidadejecutoraTextBox1.Enabled = False
        jefedireccionTextBox1.Enabled = False
        jefedepartinfoTextBox1.Enabled = False
        provincia.Enabled = False
        TbxUnidadEjec.Enabled = False
        Departamentocbx.Enabled = False
    End Sub
    Private Sub DesBloqueo()
        datepicker.Enabled = True
        activo1.Enabled = True
        activo2.Enabled = True
        activo3.Enabled = True
        activo4.Enabled = True
        activo5.Enabled = True
        Descripcion1.Enabled = True
        Descripcion2.Enabled = True
        Descripcion3.Enabled = True
        Descripcion4.Enabled = True
        Descripcion5.Enabled = True
        Marca1.Enabled = True
        Marca2.Enabled = True
        Marca3.Enabled = True
        Marca4.Enabled = True
        Marca5.Enabled = True
        serie1.Enabled = True
        serie2.Enabled = True
        serie3.Enabled = True
        serie4.Enabled = True
        serie5.Enabled = True
        Modelo1.Enabled = True
        Modelo2.Enabled = True
        Modelo3.Enabled = True
        Modelo4.Enabled = True
        Modelo5.Enabled = True


        jefedeparTextBox1.Enabled = True
        jefedeunidadejecutoraTextBox1.Enabled = True
        jefedireccionTextBox1.Enabled = True
        jefedepartinfoTextBox1.Enabled = True
        provincia.Enabled = True
        TbxUnidadEjec.Enabled = True
        Departamentocbx.Enabled = True
    End Sub
#End Region
    Protected Sub btnnuevo_Click(sender As Object, e As EventArgs) Handles btnnuevo.Click
        ALERTAS_DESACTIVADOS()
        autogenera()
        linea1.Visible = True
        btnCancel.Visible = True
        tbnguardar.Enabled = True
        'btneditar.Enabled = False
        btnPopup.Enabled = False
        LimpiarControles()
        DesBloqueo()
        Session("IDdescarte") = txtcodigo.Text
    End Sub
    Protected Sub btnCancel_Click(sender As Object, e As EventArgs) Handles btnCancel.Click
        ALERTAS_DESACTIVADOS()
        tbnguardar.Enabled = False
        btnCancel.Visible = False
        Bloqueo()
        LimpiarControles()
        linea2.Visible = False
        linea3.Visible = False
        linea4.Visible = False
        linea5.Visible = False
        BusquedaActivo2()
        BusquedaActivo3()
        BusquedaActivo4()
        BusquedaActivo5()
        elimiarfila2.Enabled = True
        elimiarfila3.Enabled = True
        elimiarfila4.Enabled = True
        elimiarfila5.Enabled = True
        'btneditar.Enabled = False
        btnPopup.Enabled = False
        Conteo()
    End Sub
    Protected Sub agregarfila1_Click(sender As Object, e As EventArgs) Handles agregarfila1.Click
        linea2.Visible = True
    End Sub
    Protected Sub agregarfila2_Click(sender As Object, e As EventArgs) Handles agregarfila2.Click
        linea3.Visible = True
        elimiarfila2.Enabled = False
    End Sub
    Protected Sub elimiarfila2_Click(sender As Object, e As EventArgs) Handles elimiarfila2.Click
        linea2.Visible = False
        BusquedaActivo2()
    End Sub
    Protected Sub agregarfila3_Click(sender As Object, e As EventArgs) Handles agregarfila3.Click
        linea4.Visible = True
        elimiarfila3.Enabled = False
    End Sub
    Protected Sub elimiarfila3_Click(sender As Object, e As EventArgs) Handles elimiarfila3.Click
        linea3.Visible = False
        BusquedaActivo3()
        elimiarfila2.Enabled = True
    End Sub
    Protected Sub agregarfila4_Click(sender As Object, e As EventArgs) Handles agregarfila4.Click
        linea5.Visible = True
        elimiarfila4.Enabled = False
    End Sub
    Protected Sub elimiarfila4_Click(sender As Object, e As EventArgs) Handles elimiarfila4.Click
        linea4.Visible = False
        BusquedaActivo4()
        elimiarfila3.Enabled = True
    End Sub
    Protected Sub elimiarfila5_Click(sender As Object, e As EventArgs) Handles elimiarfila5.Click
        linea5.Visible = False
        BusquedaActivo5()
        elimiarfila4.Enabled = True
    End Sub
    Protected Sub BtnBuscarActivosAC_Click(sender As Object, e As EventArgs) Handles BtnBuscarActivosAC.Click
        If TxtBuscActivo2.Text = "" Then
            ALERTAS_DESACTIVADOS()
            '  ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
            AlertaDIV.Visible = True
            sjServert.InnerText = "Favor ingrese numero de activo "

        ElseIf TxtBuscActivo2.Text <> "" Then
            ALERTAS_DESACTIVADOS()
            MOSTRAR_Activos()
            'btneditar.Enabled = True
            btnPopup.Enabled = True

            Session("Activo") = TxtBuscActivo2.Text
            Session("IDdescarte") = txtcodigo.Text

            btnCancel.Visible = True
        End If
    End Sub
    Protected Sub ALERTAS_DESACTIVADOS()
        AlertaDIV.Visible = False
        AlertaErrorDIV.Visible = False
        AlertaCorrectoDIV.Visible = False
    End Sub
    Protected Sub btnPopup_Click(sender As Object, e As EventArgs) Handles btnPopup.Click
        If Session("IDdescarte") = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe registro de evaluación" & "');", True)

        Else
            Response.Redirect("DescarteReporte.aspx", True)
            btnPopup.Enabled = False
        End If

    End Sub

    'Protected Sub btneditar_Click(sender As Object, e As EventArgs) Handles btneditar.Click
    '    If CheckBoxVenta.Checked = True Then
    '        CheckBoxVenta.Text = "X"
    '    Else
    '        CheckBoxVenta.Text = ""
    '    End If

    '    If CheckBoxDescarte.Checked = True Then
    '        CheckBoxDescarte.Text = "X"
    '    Else
    '        CheckBoxDescarte.Text = ""
    '    End If
    '    objQuery.AgregarDatos("SP_UPDATE_descarte",
    '                          txtcodigo.Text,
    '                          CheckBoxDescarte.Text,
    '                          CheckBoxVenta.Text,
    '                          provincia.Text,
    '                          TbxUnidadEjec.Text,
    '                          Departamentocbx.Text,
    '                          datepickert.Text.ToString,
    '                          activo1.Text,
    '                          activo2.Text,
    '                          activo3.Text,
    '                          activo4.Text,
    '                          activo5.Text,
    '                          Descripcion1.Text,
    '                          Descripcion2.Text,
    '                          Descripcion3.Text,
    '                          Descripcion4.Text,
    '                          Descripcion5.Text,
    '                          Marca1.Text,
    '                          Marca2.Text,
    '                          Marca3.Text,
    '                          Marca4.Text,
    '                          Marca5.Text,
    '                          serie1.Text,
    '                          serie2.Text,
    '                          serie3.Text,
    '                          serie4.Text,
    '                          serie5.Text,
    '                          Modelo1.Text,
    '                          Modelo2.Text,
    '                          Modelo3.Text,
    '                          Modelo4.Text,
    '                          Modelo5.Text,
    '                          jefedeparTextBox1.Text,
    '                          jefedepartinfoTextBox1.Text,
    '                          jefedeunidadejecutoraTextBox1.Text,
    '                          jefedireccionTextBox1.Text)


    '    CheckBoxDescarte.Text = "Descarte"
    '    CheckBoxVenta.Text = "Venta"
    '    CheckBoxDescarte.Checked = False
    '    CheckBoxVenta.Checked = False

    '    LimpiarControles()
    '    limpiarActivo()
    '    ALERTAS_DESACTIVADOS()
    '    AlertaCorrectoDIV.Visible = True
    '    AlertaAFcorrecto.InnerText = "¡Actualizado Correctamente!"
    '    'ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Guardado Correctamente! " & "');", True)
    '    LimpiarControles()

    'End Sub

End Class