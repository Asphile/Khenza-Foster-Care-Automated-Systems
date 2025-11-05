<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="CaseWorkerManagment.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm13" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
             <div class="container-fluid">
  <div class="row">
    <div class="col-md-5">
<div class="card" style="background-color: #F7F7F7; border: 1px solid #87CEEB;">
        <div class="card-body">
          <div class="row">
            <div class="col">
              <center>
                <h3>    CaseWorker Details</h3>
              </center>
            </div>
          </div><br />
          <div class="row">
            <div class="col">
              <center>
                <img src="imgs/AdminD.jpg" width="100" />
              </center>
            </div>
          </div><br />
          <div class="row">
            <div class="col">
              <hr />
            </div>
          </div><br />
          <div class="row">
            <div class="col-md-4">
              <label>Caseworker ID</label>
              <div class="form-group">
                <div class="input-group">
                  <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="Caseworker ID"></asp:TextBox>
                </div>
              </div>
            </div>
            <div class="col-md-8">
              <label>CaseWorker Name</label>
              <div class="form-group">
                <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Caseworker Name" TextMode="SingleLine"></asp:TextBox>
              </div>
            </div>
          </div><br />
          <div class="row">
            <div class="col-md-8">
              <label>CaseWorker Password</label>
              <div class="form-group">
                <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" placeholder="Caseworker Password" TextMode="Password"></asp:TextBox>
              </div>
            </div>
          </div>
          <br />
          <div class="row">
            <div class="col-md-4">
              <div class="form-group">
                <asp:Button class="btn btn-success btn-block form-control btn-lg" ID="Button1" runat="server" Text="Add" OnClick="Button1_Click"/>
              </div>
            </div>
            <div class="col-md-4">
              <div class="form-group">
                <asp:Button class="btn btn-warning btn-block form-control btn-lg" ID="Button2" runat="server" Text="Update" OnClick="Button2_Click"/>
              </div>
            </div>
            <div class="col-md-4">
              <div class="form-group">
                <asp:Button class="btn btn-danger btn-block form-control btn-lg" ID="Button3" runat="server" Text="Delete" OnClick="Button3_Click"/>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div><br />
      

<div class="col-md-6">
    <div class="card">
        <div class="card-body">
            <div class="row">               
                <div class="col">
                    <center>
                        <h3>CaseWorker Details</h3>
                    </center>
                </div>
            </div>
           </div>
            </div><br />
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:Khenza_Foster_careConnectionString6 %>" SelectCommand="SELECT * FROM [Admin_login]"></asp:SqlDataSource>
            <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" AutoGenerateColumns="False" DataKeyNames="AdminID" DataSourceID="SqlDataSource1" Width="660px">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:BoundField DataField="AdminID" HeaderText="AdminID" ReadOnly="True" SortExpression="AdminID" />
                    <asp:BoundField DataField="AdminName" HeaderText="AdminName" SortExpression="AdminName" />
                    <asp:BoundField DataField="AdminPassword" HeaderText="AdminPassword" SortExpression="AdminPassword" />
                </Columns>
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
           
</div>


   </div>
</div>

</asp:Content>
