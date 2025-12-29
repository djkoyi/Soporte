Public Class WebForm5
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Not IsPostBack Then
            RegistroDatosConsulta.Value = Session("NumeroImpresionActivo")
            'Dim existingClasses As String = tbbody2.Attributes("class")
            'tbbody2.Attributes.Add("class", existingClasses & " hidden")

            'Dim existingClasses2 As String = tbbody3.Attributes("class")
            'tbbody3.Attributes.Add("class", existingClasses2 & " hidden")

            'Dim existingClasses3 As String = tbbody4.Attributes("class")
            'tbbody4.Attributes.Add("class", existingClasses3 & " hidden")

            'Dim existingClasses4 As String = tbbody5.Attributes("class")
            'tbbody5.Attributes.Add("class", existingClasses4 & " hidden")

            'Dim Desabilitar As String = TODO.Attributes("class")
            'TODO.Attributes.Add("class", existingClasses & " hidden")

            REGISTROConfir.Text = Session("valor")
        End If
    End Sub
End Class