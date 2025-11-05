<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <section class="hero contact-hero">
    <div class="hero-text">
        <h1>Admin Homepage</h1>
        <p>Manage, Oversee, Support</p>
    </div>
</section>
<section class="about-section">
    <div class="about-container">
        <h2>Admin Dashboard</h2>
        <p>As an administrator, you play a critical role in overseeing the child welfare system. Here's an overview of your tasks:</p>
        <ul>
            <li>Manage caseworker accounts and assignments.</li>
            <li>Oversee the adoption process and ensure timely completion.</li>
            <li>Provide support to caseworkers and ensure they have the resources they need.</li>
        </ul>
        <p>Our admin team is committed to ensuring the smooth operation of the child welfare system. We're here to support you and the caseworkers every step of the way.</p>
    </div>
</section>
<div class="container">
    <div class="row">
        <div class="col-md-12 mx-auto">
            <hr />
            <div class="row">
                <div class="col-md-4 mb-3">
                    <a href="CaseWorkerManagment.aspx" class="btn btn-light btn-block text-dark">
                        <i class="fa fa-user-plus"></i> Add Caseworker
                    </a>
                </div>
                <div class="col-md-4 mb-3">
                    <a href="ChildIssued.aspx" class="btn btn-light btn-block text-dark">
                        <i class="fa fa-exchange"></i> See Matching
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>
</asp:Content>
