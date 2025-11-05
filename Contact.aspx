<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Khenza_Foster_Care_Automated_Systems.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Section -->
    <section class="bg-primary text-white text-center p-5">
        <h1 class="display-4">Contact Us</h1>
        <p class="lead">We’d love to hear from you. Get in touch today.</p>
    </section>

    <!-- Contact Form Section -->
    <section class="section-padding">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 mb-4">
                    <h2>Send Us a Message</h2>
                    <form>
                        <div class="form-group mb-3">
                            <label class="form-label" for="name">Full Name</label>
                            <input id="name" class="form-control" placeholder="Your name" required="required" type="text">
                        </div>
                        <div class="form-group mb-3">
                            <label class="form-label" for="email">Email Address</label>
                            <input id="email" class="form-control" placeholder="Your email" required="required" type="email">
                        </div>
                        <div class="form-group mb-3">
                            <label class="form-label" for="subject">Subject</label>
                            <input id="subject" class="form-control" placeholder="Subject" required="required" type="text">
                        </div>
                        <div class="form-group mb-3">
                            <label class="form-label" for="message">Message</label>
                            <textarea id="message" class="form-control" placeholder="Write your message..." required="required" rows="5"></textarea>
                        </div>
                        <button class="btn btn-primary" type="submit">Send Message</button>
                    </form>
                </div>
                <div class="col-lg-6">
                    <h2>Contact Information</h2>
                    <p><strong>Address:</strong> 123 Hope Street, Johannesburg, South Africa</p>
                    <p><strong>Phone:</strong> ‪+27 11 555 1234‬</p>
                    <p><strong>Email:</strong> support@khenzafostercare.org</p>
                    <p>Our team is available Monday to Friday, 9 AM - 5 PM.</p>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
