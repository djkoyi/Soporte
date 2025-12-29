Imports System.Web.Services
Imports System.Web.Services.Protocols
Imports System.ComponentModel
Imports System
Imports System.Configuration
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.Script.Serialization


' Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente.
<System.Web.Script.Services.ScriptService()>
<System.Web.Services.WebService(Namespace:="http://tempuri.org/")>
<System.Web.Services.WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)>
<ToolboxItem(False)>
Public Class EmployeeService
    Inherits System.Web.Services.WebService
    <WebMethod>
    Public Function GetEmployeeById(ByVal employeeId As Integer) As Employee
        Dim employee As New Employee()

        Dim cs As String = ConfigurationManager.ConnectionStrings("DBCS").ConnectionString
        Using con As New SqlConnection(cs)
            Dim cmd As New SqlCommand("spGetEmployeeById", con)
            cmd.CommandType = CommandType.StoredProcedure

            Dim parameter As New SqlParameter()
            parameter.ParameterName = "@Id"
            parameter.Value = employeeId

            cmd.Parameters.Add(parameter)
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                employee.ID = Convert.ToInt32(rdr("Id"))
                employee.Name = rdr("Name").ToString()
                employee.Gender = rdr("Gender").ToString()
                employee.Salary = Convert.ToInt32(rdr("Salary"))
            Loop
        End Using

        Return employee
    End Function

    <WebMethod>
    Public Sub AddEmployee(ByVal emp As Employee)
        Dim CS As String = ConfigurationManager.ConnectionStrings("aaa").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("spAddNewEmployee", con)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@Name",
                    .Value = emp.Name
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@Gender",
                    .Value = emp.Gender
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@Phone",
                    .Value = emp.Phone
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@Email",
                    .Value = emp.Email
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@Age",
                    .Value = emp.Age
                })
            cmd.Parameters.Add(New SqlParameter() With {
                    .ParameterName = "@Salary",
                    .Value = emp.Salary
                })
            con.Open()
            cmd.ExecuteNonQuery()
        End Using
    End Sub

    <WebMethod>
    Public Sub GetAllEmployees()
        Dim listEmployee As New List(Of Employee)()
        Dim CS As String = ConfigurationManager.ConnectionStrings("aaa").ConnectionString
        Using con As New SqlConnection(CS)
            Dim cmd As New SqlCommand("spGetEmployees", con)
            cmd.CommandType = CommandType.StoredProcedure
            con.Open()
            Dim rdr As SqlDataReader = cmd.ExecuteReader()
            Do While rdr.Read()
                Dim employee As New Employee()
                employee.ID = Convert.ToInt32(rdr("ID"))
                employee.Name = rdr("Name").ToString()
                employee.Gender = rdr("Gender").ToString()
                employee.Phone = rdr("Phone").ToString()
                employee.Email = rdr("Email").ToString()
                employee.Age = Convert.ToInt32(rdr("Age"))
                employee.Salary = rdr("Salary").ToString()

                listEmployee.Add(employee)
            Loop
        End Using
        Dim js As New JavaScriptSerializer()
        Context.Response.Write(js.Serialize(listEmployee))
    End Sub


End Class