<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ChildSelect.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div class="container">
      <div class="row">
          <div class="col-md-6 mx-auto">
              <div class="card" style="background-color: #F7F7F7; border: 1px solid #87CEEB;">
                  <div class="card-body">
                      <!-- Header Section -->
                      <div class="row">
                          <div class="col">
                              <center>
                                  <h3>Children Checklist</h3>
                              </center>
                          </div>
                      </div><br />
                      <div class="row">
                          <div class="col">
                              <hr>
                          </div>
                      </div><br />

                      <!-- User ID Input -->
                      <div class="row">
                          <div class="col">
                              <asp:Label ID="lblUserId" runat="server" Text="Enter Your User ID:"></asp:Label>
                              <asp:TextBox ID="txtUserId" runat="server" CssClass="form-control" />
                          </div>
                      </div><br />
                      <br />

                      <!-- Children Checklist -->
                      <div class="row">
                          <div class="col">
                              <div class="form-group">
                                  <asp:CheckBoxList ID="CheckBoxList1" runat="server" 
                                      DataSourceID="SqlDataSource1" 
                                      DataTextField="FullName" 
                                      DataValueField="ChildId" 
                                      CssClass="checkbox-list">
                                  </asp:CheckBoxList>
                                  <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                      ConnectionString="<%$ ConnectionStrings:Khenza_Foster_careConnectionString6 %>" 
                                      SelectCommand="SELECT ChildId, FullName FROM child_Placement" />
                              </div>
                          </div>
                      </div>
                      <br />
                      <div class="col">
                          <center>
                             <a href="childrenProfile.aspx"> See children Profile once again</a><br /><br />
                          </center>
                               
                      </div>

                      <!-- Submit Button -->
                      <div class="row">
                          <div class="col">
                              <asp:Button ID="Button1" runat="server" Text="Submit Adoption Request" CssClass="btn btn-primary" OnClick="Button1_Click"/>
                          </div>
                      </div><br />
                  </div>
              </div>
                <a href="UserHome.aspx" class="btn btn-link"> << Exit to home</a> <br /><br />
          </div>
      </div>
  </div>
</asp:Content>
