Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web

''' <summary>
''' Summary description for Alert
''' </summary>
Public Class Alert
    'Public Sub New()
    '    '
    '    ' TODO: Add constructor logic here
    '    '
    '    'Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "Alert('success','title','msg')", true);

    '    '----- One Way----If you are not using ScriptManager on page-------------

    'End Sub
    Public Sub callAlert(ByVal success As String, ByVal title As String, ByVal msg As String)

        Dim mypage As System.Web.UI.Page = DirectCast(HttpContext.Current.Handler, System.Web.UI.Page)
        mypage.RegisterStartupScript("alert", "<script language=javascript>Alert('" & success & "','" & title & "','" & msg & "');</script>")
        'mypage.RegisterStartupScript("alert", "<script language=javascript>Alert(" + success + "," + title + "," + msg + ");</script>");

    End Sub
End Class