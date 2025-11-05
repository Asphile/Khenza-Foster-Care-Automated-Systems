<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="MemberManager.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm20" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
             <a href="ChildIssued.aspx"> Match</a><br /><br />
         

      <div class="col-md-12">
    <div class="card">
        <div class="card-body">
            <div class="row">
                <div class="col">
                    <h3 class="text-center">Matching List</h3>
                </div>
            </div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:Khenza_Foster_careConnectionString6 %>" 
                SelectCommand="SELECT * FROM [Adopt_forms]">
            </asp:SqlDataSource>
            <asp:GridView ID="GridView1" runat="server" 
                AutoGenerateColumns="False" 
                DataKeyNames="UserID" 
                DataSourceID="SqlDataSource1" 
                CssClass="table table-striped">
                <Columns>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <div class="container-fluid">
                                <div class="row">
                                    <div class="col-12">
                                        <h4><asp:Label ID="Label1" runat="server" Font-Bold="True" Text='<%# Eval("FullName") %>'></asp:Label></h4>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12">
                                        <p>
                                            <b>UserID:</b> <asp:Label ID="Label3" runat="server" Font-Bold="True" Text='<%# Eval("UserID") %>'></asp:Label><br />
                                            <b>Date Of Birth:</b> <asp:Label ID="Label4" runat="server" Font-Bold="True" Text='<%# Eval("DateOfBirth") %>'></asp:Label><br />
                                            <b>Identity Number:</b> <asp:Label ID="Label2" runat="server" Font-Bold="True" Text='<%# Eval("IdentityNumber") %>'></asp:Label><br />
                                            <b>ContactNo:</b> <asp:Label ID="Label5" runat="server" Font-Bold="True" Text='<%# Eval("ContactNo") %>'></asp:Label>
                                        </p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12">
                                        <p>
                                            <b>EmailID:</b> <asp:Label ID="Label6" runat="server" Font-Bold="True" Text='<%# Eval("EmailID") %>'></asp:Label><br />
                                            <b>MaritalStatus:</b> <asp:Label ID="Label7" runat="server" Font-Bold="True" Text='<%# Eval("MaritalStatus") %>'></asp:Label><br />
                                            <b>ChildrenInHome:</b> <asp:Label ID="Label8" runat="server" Font-Bold="True" Text='<%# Eval("ChildrenInHome") %>'></asp:Label>
                                        </p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12">
                                        <p>
                                            <b>Income:</b> <asp:Label ID="Label9" runat="server" Font-Bold="True" Text='<%# Eval("Income") %>'></asp:Label><br />
                                            <b>Employer:</b> <asp:Label ID="Label10" runat="server" Font-Bold="True" Text='<%# Eval("Employer") %>'></asp:Label><br />
                                            <b>Occupation:</b> <asp:Label ID="Label11" runat="server" Font-Bold="True" Text='<%# Eval("Occupation") %>'></asp:Label>
                                        </p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12">
                                        <p>
                                            <b>Medical Condition:</b> <asp:Label ID="Label12" runat="server" Font-Bold="True" Text='<%# Eval("MedicalCondition") %>'></asp:Label><br />
                                            <b>Medications:</b> <asp:Label ID="Label13" runat="server" Font-Bold="True" Text='<%# Eval("Medications") %>'></asp:Label>
                                        </p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-12">
                                        <p>
                                            <b>Criminal Conviction:</b> <asp:Label ID="Label14" runat="server" Font-Bold="True" Text='<%# Eval("CriminalConviction") %>'></asp:Label><br />
                                            <b>Criminal Explanation:</b> <asp:Label ID="Label15" runat="server" Font-Bold="True" Text='<%# Eval("CriminalExplanation") %>'></asp:Label><br />
                                            <b>Adoption Reason:</b> <asp:Label ID="Label16" runat="server" Font-Bold="True" Text='<%# Eval("AdoptionReason") %>'></asp:Label><br />
                                            <b>Child Care Plan:</b> <asp:Label ID="Label17" runat="server" Font-Bold="True" Text='<%# Eval("ChildCarePlan") %>'></asp:Label><br />
                                            <b>Child Selected:</b> <asp:Label ID="Label18" runat="server" Font-Bold="True" Text='<%# Eval("ChildSelect") %>'></asp:Label>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</div>

</asp:Content>
