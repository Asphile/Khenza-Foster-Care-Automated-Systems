<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserLogin.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
    <div class="row">
        <div class="col-md-6 mx-auto">
            <div class="card" style="background-color: #F7F7F7; border: 1px solid #87CEEB;">
                <div class="card-body text-center">
                   <div class="row">
                      <div class="col">
                          <center>
                           <img src="imgs/sign-in-icon-3.jpg" width="100" />
                          </center>
                      </div>
                  </div><br />
                    <h3 class="mt-3">Parent Login</h3>
                    <hr />
                    
                    <label>Parent ID</label>
                    <div class="form-group">
                        <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" placeholder="Parent ID" TextMode="SingleLine"></asp:TextBox>
                    </div>
                    
                    <label>Password</label>
                    <div class="form-group">
                        <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="Password" TextMode="Password"></asp:TextBox>
                    </div>
                    <br />
                    <div class="form-group">
                        <asp:Button CssClass="btn btn-success btn-block btn-lg" ID="Button3" runat="server" Text="Login" Width="199px" OnClick="Button3_Click"/>
                    </div>
                    <br />
                    <div class="form-group">
                        <a href="UserSigIn.aspx" class="btn btn-info btn-block btn-lg">Sign Up</a>
                    </div>
                    
                    <div class="form-group">
                        <asp:Label ID="countdown" runat="server" ForeColor="Red" />
                    </div>

                </div>
            </div>                    
                    <a href="homepage.aspx" class="btn btn-link"> << Exit to home</a>
        </div>
    </div>
</div>


</asp:Content>
