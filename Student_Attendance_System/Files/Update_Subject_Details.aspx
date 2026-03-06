_<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Update_Subject_Details.aspx.cs" Inherits="Project_Attendance_System.Files.Update_Subject2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title></title>
    <style type="text/css">
        body
        {
            font-family:Arial,sans-serif;
            background-color:#f2f2f2;
            margin:0;
            padding:0;
            }
        .container
        {
            width:70%;
            margin:20px auto;
            padding:5px;
            background-color:#fff;
            border:1px solid #ddd;
            border-radius:10px;
            box-shadow:0 0 10px rgba(0,0,0,0.1);
            }
        .form-group
        {
            margin-bottom:10px;   
            }
        .form-group input[type="text"], .form-group input[type="number"]
        {
            width:90%;
            margin-left:4%;
            height:30px;
            padding:10px;
            border:1px solid #ccc;
            border-radius:5px;
            background-color:#f9f9f9;
            }
            
        select
        {
            width:92%;
            margin-left:4%;
            height:47px;
            padding:10px;
            border:1px solid #ccc;
            border-radius:5px;
            background-color:#f9f9f9;
        }
        .form-control1
        {
            margin-left:4%;
            }
        .form-group input[type="text"]:focus, form-group input[type="number"]:focus
        {
            border-color:#aaa;
            box-shadow:0 0 10px rgba(0,0,0,0.1);
            }
        .btn-submit
        {
            width:12%;
            margin-left:4%;
            height:40px;
            background-color:#4CAF50;
            color:#fff;
            padding:10px;
            border:none;
            border-radius:5px;
            cursor:pointer;
            }
        .btn-submit:hover
        {
            background-color:#3e8e41;
            }
        .btn-back
        {
            width:12%;
            margin-left:4%;
            height:40px;
            background-color:#999;
            color:#fff;
            padding:10px;
            border:none;
            border-radius:5px;
            cursor:pointer;
            }
        .btn-back:hover
        {
            background-color:#777;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
                <h2 style="color:#333;" align="center">Update Subject Information</h2>
                <div class="form-group">
                    <asp:Label ID="lblSub_code" runat="server" Text="Subject Code" CssClass="form-control1"></asp:Label><br />
                    <asp:TextBox ID="txtSub_code" runat="server" type="text"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblSub_name" runat="server" Text="Subject Name" CssClass="form-control1"></asp:Label><br />
                    <asp:TextBox ID="txtSub_name" runat="server" type="text" ></asp:TextBox>
                </div>
                 <div class="form-group">
                    <asp:Label ID="lblSub_teacher" runat="server" Text="Subject Teacher" CssClass="form-control1"></asp:Label><br />
                     <asp:DropDownList ID="ddlSub_teacher" runat="server">
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblClass" runat="server" Text="Class" CssClass="form-control1"></asp:Label><br />
                     <asp:DropDownList ID="ddlClass" runat="server">
                        <asp:ListItem>BCA</asp:ListItem>
                        <asp:ListItem>BBA</asp:ListItem>
                        <asp:ListItem>BBA-ITM</asp:ListItem>
                        <asp:ListItem>BCOM</asp:ListItem>
                        <asp:ListItem>MCOM</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblSem" runat="server" Text="Semester" CssClass="form-control1"></asp:Label><br />
                    <asp:DropDownList ID="ddlSem" runat="server">
                        <asp:ListItem>1</asp:ListItem>
                        <asp:ListItem>2</asp:ListItem>
                        <asp:ListItem>3</asp:ListItem>
                        <asp:ListItem>4</asp:ListItem>
                        <asp:ListItem>5</asp:ListItem>
                        <asp:ListItem>6</asp:ListItem>
                        <asp:ListItem>7</asp:ListItem>
                        <asp:ListItem>8</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <asp:Label ID="lblDiv" runat="server" Text="Division" CssClass="form-control1"></asp:Label><br />
                    <asp:DropDownList ID="ddlDiv" runat="server">
                        <asp:ListItem>A</asp:ListItem>
                        <asp:ListItem>B</asp:ListItem>
                        <asp:ListItem>C</asp:ListItem>
                        <asp:ListItem>ALL</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" class="btn-submit" OnClick="btnSubmit_Click" />
                    <asp:Button ID="btnBack" runat="server" Text="Back" class="btn-back" OnClick="btnBack_Click" />
                </div>
        </div>
    </form>
</body>
</html>
