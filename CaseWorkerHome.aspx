<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="CaseWorkerHome.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm12" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="hero contact-hero">
        <div class="hero-text">
            <h1>Caseworker Homepage</h1>
            <p>Support, Guide, Empower</p>
        </div>
    </section>
    <section class="about-section">
    <div class="about-container">
        <h2>Get Started with Our Caseworker Services</h2>
        <p>Our dedicated caseworkers are here to support you every step of the way. Here's how to get started:</p>
        <ul>
            <li>If you're interested in adopting a child, click on the "Adoption Form" button to fill out an application. Our caseworkers will guide you through the process and provide support every step of the way.</li>
            <li>If you're looking to foster a child, click on the "Foster Care" button to learn more about the process and submit an inquiry. Our caseworkers will help you understand the requirements and provide ongoing support.</li>
            <li>If you're a child or family member seeking support, click on the "Contact Us" button to reach out to our team. Our caseworkers will assess your needs and provide guidance and support to ensure your well-being.</li>
        </ul>
        <p>Our dedicated caseworkers are committed to providing personalized support and guidance to help you navigate the child welfare system. We're here to help you every step of the way.</p>
    </div>
</section>
    <div class="container">
    <div class="row">
        <div class="col-md-12 mx-auto">
            <hr />
            <div class="row">
                <div class="col-md-4 mb-3">
                    <a href="ChildPlacement.aspx" class="btn btn-light btn-block text-dark">
                        <i class="fa fa-child"></i> Add Child
                    </a>
                </div>
                <div class="col-md-4 mb-3">
                    <a href="MemberManager.aspx" class="btn btn-light btn-block text-dark">
                        <i class="fa fa-file-text"></i> Adoption Form request
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

</asp:Content>
