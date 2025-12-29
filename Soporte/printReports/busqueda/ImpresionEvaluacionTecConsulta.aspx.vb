Imports System.Data.SqlClient
Imports CrystalDecisions.CrystalReports.Engine
Public Class ImpresionEvaluacionTecConsulta
    Inherits System.Web.UI.Page
    Private con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ToString())
    Private Sub ImpresionEvaluacionTecnica_Load(sender As Object, e As EventArgs) Handles Me.Load
        Img1_Click()
    End Sub
    Protected Sub Img1_Click()
        If Not IsPostBack Then
            GenerateReport()

        End If
        Dim cmd As New SqlCommand("sp_Consulta_evaluacion_ID_Imprimir", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@numero", Session("NumeroImpresionActivo"))
        Dim da As New SqlDataAdapter()
        da.SelectCommand = cmd
        Dim datatable As New DataTable()
        da.Fill(datatable) ' getting value according to imageID and fill dataset
        'Dim crystalReport As New ReportDocument()
        Dim crystalReport As New ReportDocument() ' creating object of crystal report
        '  crystalReport.Load(Server.MapPath("~/CrystalPersonInfo.rpt")) ' path of report
        crystalReport.Load(Server.MapPath("~/REPORTES/busqueda/EvaluacionTecnicaConsulta.rpt")) ' path of report
        crystalReport.SetDatabaseLogon("SoporteVeraguas", "sqlveraguas", ".\sqlexpress", "informes")
        crystalReport.SetDataSource(datatable) ' binding datatable
        CrystalReportViewer1.ReportSource = crystalReport
        'crystalReport.ExportToHttpResponse(CrystalDecisions.Shared.ExportFormatType.PortableDocFormat, Response, True, "Evaluacion" + Session("NumeroImpresionActivo"))
        crystalReport.ExportToHttpResponse(CrystalDecisions.Shared.ExportFormatType.PortableDocFormat, Response, False, "")
        'here i have use [ CrystalDecisions.Shared.ExportFormatType.PortableDocFormat ] to Export in PDF

    End Sub
    Protected Sub GenerateReport()
        Dim cmd As New SqlCommand("sp_Consulta_evaluacion_ID_Imprimir", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@numero", Session("NumeroImpresionActivo"))
        Dim da As New SqlDataAdapter()
        da.SelectCommand = cmd
        Dim datatable As New DataTable()
        da.Fill(datatable) ' getting value according to imageID and fill dataset
        Dim crystalReport As New ReportDocument() ' creating object of crystal report
        '  crystalReport.Load(Server.MapPath("~/CrystalPersonInfo.rpt")) ' path of report
        crystalReport.Load(Server.MapPath("~/REPORTES/busqueda/EvaluacionTecnicaConsulta.rpt")) ' path of report
        crystalReport.SetDatabaseLogon("SoporteVeraguas", "sqlveraguas", ".\sqlexpress", "informes")
        crystalReport.SetDataSource(datatable) ' binding datatable
        CrystalReportViewer1.ReportSource = crystalReport
    End Sub


End Class