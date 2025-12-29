Public Class GestionActivos
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        'If My.Request.Params("__EVENTTARGET") = "ImpresionActivoServer" Then
        REGISTROConfir.Text = Session("valor")

        'End If
    End Sub

    Protected Sub Imprimir_Click(sender As Object, e As EventArgs) Handles Imprimir.Click
        Session("NumeroImpresionActivo") = ActivoImpresion.Text
        Response.Redirect("/printReports/ExportRecords.aspx", True)
                    REGISTROConfir.Text = Session("valor")
    End Sub
End Class