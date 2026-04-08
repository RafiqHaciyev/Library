<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Library.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <title>Daxil ol</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Daxil ol</h2>

        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" /><br />

        <label>İstifadəçi adı:</label><br />
        <asp:TextBox ID="txtUsername" runat="server" /><br /><br />

        <label>Şifrə:</label><br />
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" /><br /><br />

        <asp:Button ID="btnLogin" runat="server" Text="Daxil ol" OnClick="btnLogin_Click" />
        <br /><br />
        <a href="Register.aspx">Hesabınız yoxdur? Qeydiyyat</a>
    </form>
</body>
</html>