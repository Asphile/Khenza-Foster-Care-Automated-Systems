<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="CaseWorker.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm11" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <div class="container">
    <div class="row">
        <div class="col-md-6 mx-auto">
            <div class="card" style="background-color: #F7F7F7; border: 1px solid #87CEEB;">
                <div class="card-body">
                    <div class="row">
                        <div class="col">
                            <center>
                                <img src="imgs/Admin.jpeg" width="150" />
                            </center>
                        </div>
                    </div><br />
                    <div class="row">
                        <div class="col">
                            <center>
                                <h3>CaseWorker login</h3>
                            </center>
                        </div>
                    </div><br />
                    <div class="row">
                        <div class="col">
                            <hr>
                        </div>
                    </div><br />
                    <div class="row">
                        <div class="col">
                            <label>CaseWorker ID</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="CaseWorker ID"></asp:TextBox>
                            </div>
                            <label>Password</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Password" TextMode="Password"></asp:TextBox>
                            </div>
                            <br />
                            <div class="form-group">
                                <asp:Button CssClass="btn btn-success btn-block btn-lg" ID="Button1" runat="server" Text="Login" Height="48px" Width="511px" OnClick="Button1_Click" />
                            </div>
                        </div><br />
                    </div>
                </div>
            </div>
            <a href="Homepage.aspx"> << Exit to home</a><br />
        </div>
    </div>
</div>



</asp:Content>
