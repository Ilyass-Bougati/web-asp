<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form</title>
</head>
<style>
    * {
        font-size: 22px;
    }
</style>
<body>
    <table style="margin: 0 auto;width: 1000px;">
        <tr>
            <td>
                Id
            </td>
            <td>
                Nom
            </td>
            <td>
                Prenom
            </td>
            <td>
                Email
            </td>
            <td>
                GSM
            </td>
            <td>
                Message
            </td>
            <td>

            </td>
        </tr>
    <%        
        'ON ERROR RESUME NEXT
        PC = "Provider=SQLOLEDB;Data Source=DESKTOP-43O3FVH\SQLEXPRESS;Initial Catalog=FORMULAIRE;User ID=Form2024;Password=Form.2025"
        Set Cx = Server.CreateObject("ADODB.Connection")
        Cx.open PC

        If ERR.Number <> 0 Then
            Response.write "Problem de connexion"
            Response.End
        End If

        Set Rs = Server.CreateObject("ADODB.Recordset")
        SQL = "ps_getAll"
        Rs.Open SQL, Cx

        If Not Rs.EOF Then 
            Do Until Rs.EOF 
        %>
        <tr>
            <td>
                <%=Rs("Id")%>
            </td>
            <td>
                <%=Rs("Nom")%>
            </td>
            <td>
                <%=Rs("Prenom")%>
            </td>
            <td>
                <%=Rs("Email")%>
            </td>
            <td>
                <%=Rs("Gsm")%>
            </td>
            <td>
                <%=Rs("Message")%>
            </td>
            <td>
                <input type="checkbox" name="row" id="<%=Rs("Id")%>">
            </td>
        </tr>
        <%

                Rs.MoveNext 
            Loop
        Else
            Response.Write "No records found."
        End If
    %>
    </table>
</body>