<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- About Section -->
    <section id="about" class="section-padding">
        <div class="container">
            <div class="row text-center mb-5">
                <div class="col-md-12">
                    <h2>About Khenza Foster Care</h2>
                    <p class="lead">Helping every child find a safe, loving, and permanent home.</p>
                </div>
            </div>
            <div class="row align-items-center">
                <div class="col-lg-6 mb-4 text-center">
                    <img alt="About Us" class="img-fluid rounded shadow" src="imgs/WhatsApp Image 2025-05-22 at 00.33.38_d5002174.jpg" style="max-height: 400px;">
                </div>
                <div class="col-lg-6">
                    <h3 class="mb-3">Our Mission</h3>
                    <p>To provide a user-friendly, safe, and effective platform for adoption and foster care, ensuring that no child is left without a loving family.</p>
                    <h3 class="mb-3 mt-4">Our Vision</h3>
                    <p>A world where every child grows up in a safe, supportive, and loving environment, empowered to reach their full potential.</p>
                </div>
            </div>
            <div class="row mt-5">
                <div class="col-lg-4 col-md-6 mb-4 text-center">
                    <div class="card shadow">
                        <div class="card-body">
                            <i class="bi bi-people-fill text-primary" style="font-size: 40px;"></i>
                            <h5 class="card-title mt-3">Who We Are</h5>
                            <p class="card-text">The Khenza Foster Care Automated System is designed to connect children in need with caring families in the most efficient and secure way possible.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4 text-center">
                    <div class="card shadow">
                        <div class="card-body">
                            <i class="bi bi-heart-fill text-danger" style="font-size: 40px;"></i>
                            <h5 class="card-title mt-3">Our Values</h5>
                            <p class="card-text">We are passionate about providing a platform that makes a positive impact on the lives of children and families.</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4 text-center">
                    <div class="card shadow">
                        <div class="card-body">
                            <i class="bi bi-graph-up-arrow text-info" style="font-size: 40px;"></i>
                            <h5 class="card-title mt-3">Get in Touch</h5>
                            <p class="card-text">Contact us to learn more about our services and how we can help.</p>
                            <a class="btn btn-info" href="Contact.aspx">Contact Us</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>      


</asp:Content>
