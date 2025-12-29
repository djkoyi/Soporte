Imports System.Data.SqlClient
Imports CrystalDecisions.CrystalReports.Engine
Public Class ExportRecords
    Inherits System.Web.UI.Page
    Private con As New SqlConnection(ConfigurationManager.ConnectionStrings("default").ToString())
    Private Sub Page_Load(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles MyBase.Load
        Img1_Click()

    End Sub
    Protected Sub GenerateReport()
        Dim cmd As New SqlCommand("sp_Consulta_activos", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@activo", Session("NumeroImpresionActivo"))
        Dim da As New SqlDataAdapter()
        da.SelectCommand = cmd
        Dim datatable As New DataTable()
        da.Fill(datatable) ' getting value according to imageID and fill dataset
        Dim crystalReport As New ReportDocument() ' creating object of crystal report
        '  crystalReport.Load(Server.MapPath("~/CrystalPersonInfo.rpt")) ' path of report
        crystalReport.Load(Server.MapPath("~/REPORTES/Activos.rpt")) ' path of report
        crystalReport.SetDatabaseLogon("SoporteVeraguas", "sqlveraguas", ".\sqlexpress", "informes")
        crystalReport.SetDataSource(datatable) ' binding datatable
        CrystalReportViewer1.ReportSource = crystalReport
    End Sub
    Protected Sub Img1_Click()
        If Not IsPostBack Then
            GenerateReport()
        End If
        Dim cmd As New SqlCommand("sp_Consulta_activos", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@activo", Session("NumeroImpresionActivo"))
        Dim da As New SqlDataAdapter()
        da.SelectCommand = cmd
        Dim datatable As New DataTable()
        da.Fill(datatable) ' getting value according to imageID and fill dataset
        'Dim crystalReport As New ReportDocument()
        Dim crystalReport As New ReportDocument() ' creating object of crystal report
        '  crystalReport.Load(Server.MapPath("~/CrystalPersonInfo.rpt")) ' path of report
        crystalReport.Load(Server.MapPath("~/REPORTES/Activos.rpt")) ' path of report
        crystalReport.SetDatabaseLogon("SoporteVeraguas", "sqlveraguas", ".\sqlexpress", "informes")
        crystalReport.SetDataSource(datatable) ' binding datatable
        CrystalReportViewer1.ReportSource = crystalReport
        crystalReport.ExportToHttpResponse(CrystalDecisions.Shared.ExportFormatType.PortableDocFormat, Response, True, "datos activo " + Session("Activo"))
        'here i have use [ CrystalDecisions.Shared.ExportFormatType.PortableDocFormat ] to Export in PDF
    End Sub
End Class