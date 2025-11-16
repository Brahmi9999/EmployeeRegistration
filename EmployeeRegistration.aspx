<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeeRegistration.aspx.cs" Inherits="EmployeeManagement.EmployeeRegistration" %>

<!DOCTYPE html>

    <html xmlns="http://www.w3.org/1999/xhtml">
    <head runat="server">
        <title>Employee Registration</title>
            <style>
                body {
                    font-family: 'Segoe UI', sans-serif;
                    background: linear-gradient(to right,#4e54c8,#8f94fb);
                    display: flex;
                    justify-content: center;
                    align-items: center;
                    height: 100vh;
                    margin: 0;
                }

                .container {
                    background: #fff;
                    width: 420px;
                    padding: 30px;
                    border-radius: 15px;
                    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
                }

                h2 {
                    text-align: center;
                    color: #4e54c8;
                    margin-bottom: 20px;
                }

                .input-box {
                    margin-bottom: 15px;
                }

                .input-box label {
                    font-weight: 600;
                }

                .input-box input, .input-box select {
                    width: 100%;
                    padding: 10px;
                    border: 1px solid #aaa;
                    border-radius: 8px;
                    margin-top: 5px;
                }

                .btn {
                    width: 100%;
                    padding: 12px;
                    background: #4e54c8;
                    border: none;
                    border-radius: 8px;
                    color: white;
                    font-size: 16px;
                    cursor: pointer;
                    margin-top: 5px;
                }

                .btn:hover {
                    background: #373ea0;
                }

                #msg {
                    text-align: center;
                    margin-top: 10px;
                    font-weight: bold;
                }
            </style>
    </head>
   <body>
        <form id="form1" runat="server">
            <div class="container">
                <h2>Employee Registration</h2>

                <div class="input-box">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" placeholder="Enter employee name" CssClass="form-input"></asp:TextBox>
                </div>

                <div class="input-box">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter email" TextMode="Email"></asp:TextBox>
                </div>

                <div class="input-box">
                    <label>Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" placeholder="Enter phone number"></asp:TextBox>
                </div>

                <div class="input-box">
                    <label>Department</label>
                    <asp:DropDownList ID="ddlDepartment" runat="server">
                        <asp:ListItem Text="Select Department" Value="" />
                        <asp:ListItem>Human Resources</asp:ListItem>
                        <asp:ListItem>Finance</asp:ListItem>
                        <asp:ListItem>IT Department</asp:ListItem>
                        <asp:ListItem>Marketing</asp:ListItem>
                        <asp:ListItem>Sales</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="input-box">
                    <label>Date of Joining</label>
                    <asp:TextBox ID="txtDOJ" runat="server" TextMode="Date"></asp:TextBox>
                </div>

                <div class="input-box">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                </div>

                <asp:Button ID="btnRegister" runat="server" Text="Register Employee" CssClass="btn" OnClick="btnRegister_Click" />

                <asp:Label ID="msg" runat="server" Text="" ForeColor="Green"></asp:Label>
            </div>
        </form>
    </body>
</html>
