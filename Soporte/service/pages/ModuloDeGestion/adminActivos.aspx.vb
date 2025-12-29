Imports System.Data
Imports System.Data.SqlClient
Imports CrystalDecisions.CrystalReports.Engine
Public Class adminActivos
    Inherits System.Web.UI.Page
    Private con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ToString())
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Private Sub limpiarControles()
        txtactivo.Text = ""
        cbodexcrip.Text = ""
        txtmarca.Text = ""
        txtmodelo.Text = ""
        txtserie.Text = ""
        cboestado.Text = ""
        dateinsta.Text = ""
        dateadqui.Text = ""
        CBcodigoprovin.Text = ""
        cbositioo.Text = ""
        cbodepartamento.Text = ""
        SOSELECT.Text = ""
        txtobservacion.Text = ""
    End Sub
    Private Sub MOSTRAR_Activos()
        Try
            TblDet = ObjConsulta.MostraDatos("sp_Consulta_activos", TxtBuscActivo2.Text).Tables(0)
            txtactivo.Text = TblDet.Rows(0).Item("activo").ToString
            cbodexcrip.Text = TblDet.Rows(0).Item("descripcion").ToString
            txtmarca.Text = TblDet.Rows(0).Item("marca").ToString
            txtmodelo.Text = TblDet.Rows(0).Item("modelo").ToString
            txtserie.Text = TblDet.Rows(0).Item("serie").ToString
            cboestado.Text = TblDet.Rows(0).Item("estado").ToString
            dateinsta.Text = TblDet.Rows(0).Item("fecha_instalacion").ToString
            dateadqui.Text = TblDet.Rows(0).Item("fecha_adquisicion").ToString
            CBcodigoprovin.Text = TblDet.Rows(0).Item("provincia").ToString
            cbositioo.Text = TblDet.Rows(0).Item("unidadpertenece").ToString
            cbodepartamento.Text = TblDet.Rows(0).Item("pertenecepartamento").ToString
            SOSELECT.Text = TblDet.Rows(0).Item("SistemOperativo").ToString
            txtobservacion.Text = TblDet.Rows(0).Item("observaciones").ToString
        Catch ex As Exception
            limpiarControles()
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('No Existe el Activo: " & TxtBuscActivo2.Text & "');", True)
        End Try
    End Sub
    Protected Sub BtnBuscarActivosACT_Click1(sender As Object, e As EventArgs) Handles BtnBuscarActivosACT.Click
        If TxtBuscActivo2.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Favor ingrese numero de activo " & "');", True)
        ElseIf TxtBuscActivo2.Text <> "" Then
            MOSTRAR_Activos()
            btneditar.Enabled = True
            btnPopup.Enabled = True
            Session("Activo") = TxtBuscActivo2.Text
        End If
    End Sub
    Protected Sub btnnuevo_Click(sender As Object, e As EventArgs) Handles btnnuevo.Click
        TxtBuscActivo2.Enabled = False
        BtnBuscarActivosACT.Enabled = False
        btnCancel.Visible = True
        limpiarControles()
        tbnguardar.Enabled = True
        btneditar.Enabled = False
        btnPopup.Enabled = False
    End Sub
    Protected Sub tbnguardar_Click(sender As Object, e As EventArgs) Handles tbnguardar.Click
        If txtactivo.Text = "" Then
            ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('Debe llenar los campos para poder Registrarlo. " & "');", True)
            Exit Sub
        End If
        objQuery.AgregarDatos("SP_GUARDAR_Activos", Me.txtactivo.Text, Me.cbodexcrip.Text, Me.txtmarca.Text,
                               Me.txtmodelo.Text, Me.txtserie.Text, Me.cboestado.Text, dateinsta.Text,
                            dateadqui.Text, Me.CBcodigoprovin.Text, Me.cbositioo.Text, Me.cbodepartamento.Text,
                             Me.SOSELECT.Text, Me.txtobservacion.Text)
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Guardado Correctamente! " & "');", True)
        TxtBuscActivo2.Enabled = True
        BtnBuscarActivosACT.Enabled = True
        limpiarControles()
    End Sub
    Protected Sub btneditar_Click(sender As Object, e As EventArgs) Handles btneditar.Click
        objQuery.AgregarDatos("SP_UPDATE_Activos", Me.txtactivo.Text, Me.cbodexcrip.Text, Me.txtmarca.Text,
                               Me.txtmodelo.Text, Me.txtserie.Text, Me.cboestado.Text, dateinsta.Text,
                            dateadqui.Text, Me.CBcodigoprovin.Text, Me.cbositioo.Text, Me.cbodepartamento.Text,
                             Me.SOSELECT.Text, Me.txtobservacion.Text)
        ClientScript.RegisterStartupScript(Me.GetType(), "alert", "alert('¡Actualizado Correctamente! " & "');", True)
        limpiarControles()
    End Sub
    Protected Sub btnCancel_Click(sender As Object, e As EventArgs) Handles btnCancel.Click
        limpiarControles()
        tbnguardar.Enabled = False
        btnCancel.Visible = False
        TxtBuscActivo2.Enabled = True
        BtnBuscarActivosACT.Enabled = True
    End Sub
    Protected Sub Img1_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnPopup.Click
        'btnPopup.Attributes.Add("onclick", "javascript:url();")
        'Response.Redirect("ExportRecords.aspx", False)
    End Sub
End Class