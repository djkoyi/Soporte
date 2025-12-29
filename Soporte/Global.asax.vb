Public Class Global_asax
    Inherits HttpApplication

    Sub Application_Start(ByVal sender As Object, ByVal e As EventArgs)
        RouteConfig.RegisterRoutes(System.Web.Routing.RouteTable.Routes)
        Dim myScriptResDef As New ScriptResourceDefinition()
        myScriptResDef.Path = "~/Scripts/jquery-1.4.2.min.js"
        myScriptResDef.DebugPath = "~/Scripts/jquery-1.4.2.js"
        myScriptResDef.CdnPath = "http://ajax.microsoft.com/ajax/jQuery/jquery-1.4.2.min.js"
        myScriptResDef.CdnDebugPath = "http://ajax.microsoft.com/ajax/jQuery/jquery-1.4.2.js"
        ScriptManager.ScriptResourceMapping.AddDefinition("jquery", Nothing, myScriptResDef)

    End Sub

End Class