Imports GleamTech.FileUltimate.AspNet.UI
Public Class explorer
    Inherits System.Web.UI.Page
    Dim ObjConsulta As New CapaNegocioWEB.claseNegocio()
    Dim objQuery As New CapaNegocioWEB.claseNegocio()
    Dim TblDet As DataTable
    Dim Tbl As DataTable
    Dim OP As String
    'Private alert As New Alert()
    Private Sub Validacion()
        Try

            Dim Rango As String
            Tbl = ObjConsulta.MostraDatos("sp_Consulta_usuario_datos", Session("valor")).Tables(0)
            Rango = Tbl.Rows(0).Item("privilegios").ToString
            If Rango = "Administrador" Then
                OP = "Administrador"
            Else
                OP = "Usuario"
            End If
        Catch ex As Exception
        End Try
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Validacion()
            'PopulateUserSelector()
        End If
        SetDynamicFolderAndPermissions(OP)
    End Sub

    'Private Sub PopulateUserSelector()
    '    UserSelector.Items.Add(New ListItem("User1 (Full permissions)", "Administrador"))
    '    UserSelector.Items.Add(New ListItem("User2 (ReadOnly plus Upload permissions)", "Usuario"))
    'End Sub
    Private Sub SetDynamicFolderAndPermissions(userName As String)
        Dim rootFolder = New FileManagerRootFolder() With {
                    .Name = String.Format("Ventana de {0}", userName),
                    .Location = String.Format("D:\Servidor_Veraguas", userName)
        }

        Dim accessControl = New FileManagerAccessControl() With {
                    .Path = "\"
                    }

        Select Case userName
            Case "Administrador"
                accessControl.AllowedPermissions = FileManagerPermissions.Full
                Exit Select
            Case "Usuario"
                accessControl.AllowedPermissions = FileManagerPermissions.ReadOnly
                Exit Select
        End Select

        rootFolder.AccessControls.Add(accessControl)
        fileManager.RootFolders.Add(rootFolder)
    End Sub
End Class