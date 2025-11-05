<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm21" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container">
        <div class="row">
            <div class="col-md-12 mx-auto">
                      <section class="hero about-hero">
    <div class="hero-text">
        <h1>User Homepage</h1>
        <p>Helping every child find a safe, loving, and permanent home.</p>
    </div>
</section>

<!-- About Content -->
<section class="about-section">
    <div class="about-container">
<h2>Get Started</h2>
<p>
    To begin your journey with Khenza Foster Care, please follow these steps:
</p>
<ul>
    <li>If you're interested in adopting a child, click on the "Adoption Form" button to fill out an application.</li>
    <li>If you're looking to foster a child, click on the "Foster Care" button to learn more about the process and submit an inquiry.</li>
    <li>If you're a child or family member seeking support, click on the "Contact Us" button to reach out to our team.</li>
</ul>
<p>
    Our dedicated team will guide you through every step of the process, ensuring that you receive the support and care you need.
</p>

    </div>
</section>
                        <hr />
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <a href="childrenProfile.aspx" class="btn btn-light btn-block text-dark">
                                    <i class="fa fa-user"></i> View Children
                                </a>
                            </div>
                            <div class="col-md-4 mb-3">
                                <a href="AdoptChild.aspx" class="btn btn-light btn-block text-dark">
                                    <i class="fa fa-file-text"></i> Adoption Form
                                </a>
                            </div>
                       
                       
                            <div class="col-md-4 mb-3">
                                <a href="StatusCheck.aspx" class="btn btn-light btn-block text-dark">
                                    <i class="fa fa-info-circle"></i> Status Check
                                </a>
                            </div>
                            <div class="col-md-4 mb-3">
                                <a href="UserProfile.aspx" class="btn btn-light btn-block text-dark">
                                    <i class="fa fa-user"></i> User Profile
                                </a>
                            </div>
                         </div>
                </div>
            </div>
        </div>
</asp:Content>
