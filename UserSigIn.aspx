<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserSigIn.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container">
    <div class="row">
        <div class="col-md-8 mx-auto">
            <div class="card" style="background-color: #F7F7F7; border: 1px solid #87CEEB;">
                <div class="card-body text-center">
                    <img src="imgs/sign-in-icon-3.jpg" width="100" class="mx-auto d-block" />
                    <h3 class="mt-3">Parent Sign Up</h3>
                    <hr />
                    
                    <div class="row">
                        <div class="col-md-6">
                            <label>Full Name</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" placeholder="Full Name"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <label>Date of birth</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox4" runat="server" placeholder="Date of birth" TextMode="Date"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                     <div class="col-md-6">
                       <label>Identity Number</label>
                         <div class="form-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox7" runat="server" placeholder="IdentityNumber" TextMode="Number"></asp:TextBox>
                      </div>
                     </div>
                   
                    <div class="col-md-6">
                            <label>Contact No</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="Contact No" TextMode="Phone"></asp:TextBox>
                            </div>
                        </div>

                    </div>
                    
                    <div class="row">
                        <div class="col-md-4">
                            <label>Email ID</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Email ID" TextMode="Email"></asp:TextBox>
                            </div>
                        </div>
                       <div class="col-md-4">
                            <label>Province</label>
                            <div class="form-group">
                                <asp:DropDownList CssClass="form-control" ID="DropDownList1" runat="server">
                                    <asp:ListItem Text="Select" Value="Select" />
                                    <asp:ListItem Text="Eastern Cape" Value="Eastern Cape" />
                                    <asp:ListItem Text="Free State" Value="Free State" />
                                    <asp:ListItem Text="Gauteng" Value="Gauteng" />
                                    <asp:ListItem Text="KwaZulu-Natal" Value="KwaZulu-Natal" />
                                    <asp:ListItem Text="Limpopo" Value="Limpopo" />
                                    <asp:ListItem Text="Mpumalanga" Value="Mpumalanga" />
                                    <asp:ListItem Text="North West" Value="North West" />
                                    <asp:ListItem Text="Northern Cape" Value="Northern Cape" />
                                    <asp:ListItem Text="Western Cape" Value="Western Cape" />
                                </asp:DropDownList>
                            </div>
                        </div>
                         <div class="col-md-4">
                            <label>City</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox6" runat="server" placeholder="City"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col">
                            <label>Full Address</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox9" runat="server" placeholder="Full Address" TextMode="MultiLine" Rows="2"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <br />
                    <div class="row">
                         <div class="col">
                            <span class="badge rounded-pill bg-info text-dark">Login credentials</span>
                        </div>
                    </div>
                    
                    <div class="row">
                       <div class="col-md-6">
                            <label>User ID</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox5" runat="server" placeholder="User ID"></asp:TextBox>
                            </div>
                        </div>
                         <div class="col-md-6">
                            <label>Password</label>
                            <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox8" runat="server" placeholder="Password" TextMode="Password"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <br />
                    <div class="auto-style1">
                        <asp:Button CssClass="btn btn-success btn-block btn-lg" ID="Button1" runat="server" Text="Sign In" OnClick="Button1_Click" />
                    </div>
                </div>
            </div>
            <a href="homepage.aspx" class="btn btn-link"> << Exit to home
        </div>
    </div>
</div>
</a>
</asp:Content>
