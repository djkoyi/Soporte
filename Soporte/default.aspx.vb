Public Class Soporte
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Datos_Dashboard()
    End Sub
    Private Sub Datos_Dashboard()
        Try
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_TOTAL_activos").Tables(0)
            TotalActivos.InnerText = Tbl.Rows.Count

            Tbl = ObjConsulta.MostraDatos("sp_Consulta_TOTAL_Post_Foro").Tables(0)
            TotalPost.InnerText = Tbl.Rows.Count

            Tbl = ObjConsulta.MostraDatos("sp_Consulta_TOTAL_descarte").Tables(0)
            TotalActDescarte.InnerText = Tbl.Rows.Count

            Tbl = ObjConsulta.MostraDatos("sp_Consulta_TOTAL_Evaluacion").Tables(0)
            TotalActEvaluados.InnerText = Tbl.Rows.Count

        Catch ex As Exception
        End Try
    End Sub
End Class