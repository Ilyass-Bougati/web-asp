<%
    Nom = Replace(Request.QueryString("nom"), "'", "''")
    Prenom = Replace(Request.QueryString("prenom"), "'", "''")
    Email = Replace(Request.QueryString("email"), "'", "''")
    Gsm = Replace(Request.QueryString("gsm"), "'", "''")
    Message = Replace(Request.QueryString("message"), "'", "''")
    
    'ON ERROR RESUME NEXT
    PC = "Provider=SQLOLEDB;Data Source=DESKTOP-43O3FVH\SQLEXPRESS;Initial Catalog=FORMULAIRE;User ID=Form2024;Password=Form.2025"
    Set Cx = Server.CreateObject("ADODB.Connection")
    Cx.open PC

    If ERR.Number <> 0 Then
        Response.write "Problem de connexion"
        Response.End
    End If

    Req = "ps_insert_formulaire '" & Nom & "', '" & Prenom & "', '" & Email & "', '" & Gsm & "', '" & Message & "';"
    Cx.Execute(Req)
%>