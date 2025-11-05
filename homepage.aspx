<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <!-- Hero Section -->
<section class="hero bg-dark text-white text-center p-5" style="background-image: url('https://images.unsplash.com/photo-1516627145497-ae6968895b74'); background-size: cover; background-position: center;">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-md-8">
        <h1 class="display-4">Welcome to Khenza Foster Care Automated System</h1>
        <p class="lead">Connecting children in need with loving families, efficiently and compassionately.</p>
        <a href="UserLogin.aspx" class="btn btn-primary">Get Started</a>
      </div>
    </div>
  </div>
</section>

<!-- Features Section -->
<section class="features py-5">
  <div class="container">
    <h2 class="text-center mb-4">Our Key Features</h2>
    <div class="row">
      <div class="col-md-4 mb-4">
        <div class="card h-100">
          <div class="card-body">
            <h3 class="card-title">Easy Applications</h3>
            <p class="card-text">Submit and track your adoption application online, anytime, anywhere.</p>
          </div>
        </div>
      </div>
      <div class="col-md-4 mb-4">
        <div class="card h-100">
          <div class="card-body">
            <h3 class="card-title">Secure Records</h3>
            <p class="card-text">All personal information is kept safe and private using advanced security protocols.</p>
          </div>
        </div>
      </div>
      <div class="col-md-4 mb-4">
        <div class="card h-100">
          <div class="card-body">
            <h3 class="card-title">Faster Matching</h3>
            <p class="card-text">Our smart system quickly matches children with suitable families.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- Call to Action -->
<section class="cta bg-primary text-white text-center p-5">
  <div class="container">
    <h2>Ready to Change a Life?</h2>
    <p>Join us in giving every child a loving home. Start your journey today.</p>
    <a href="Adopt-Now.html" class="btn btn-light">Adopt Now</a>
  </div>
</section>


</asp:Content>
