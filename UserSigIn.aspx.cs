using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Khenza_Foster_Care_Automated_Systems
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            if (checkMemberExists())
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('You already have an account.');", true);
            }
            else if (!IsValidEmail(TextBox2.Text.Trim()))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Please enter a valid email address (gmail.com or ac.za).');", true);
            }
            else
            {
                signUpNewMember();
            }

        }
        bool checkMemberExists()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Member_login WHERE UserID = @UserID", con);
                    cmd.Parameters.AddWithValue("@UserID", TextBox5.Text.Trim());
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt.Rows.Count >= 1;
                }
            }
            catch (Exception ex)
            {
                // Log the exception
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('An error occurred while checking membership.');", true);
                return false;
            }
        }

        bool IsValidEmail(string email)
        {
            string[] validDomains = { "@gmail.com", "@ac.za" };
            foreach (string domain in validDomains)
            {
                if (email.EndsWith(domain, StringComparison.OrdinalIgnoreCase))
                {
                    return true;
                }
            }
            return false;
        }


        void signUpNewMember()
        {
            try
            {
                if (!DateTime.TryParse(TextBox4.Text.Trim(), out DateTime dob))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid date format.');", true);
                    return;
                }

                if (!int.TryParse(TextBox7.Text.Trim(), out int identityNumber))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid identity number.');", true);
                    return;
                }

                // Calculate age based on identity number
                string identityString = TextBox7.Text.Trim();
                string year = "20" + identityString.Substring(0, 2); // Assuming year is in the 2000s
                string month = identityString.Substring(2, 2);
                string day = identityString.Substring(4, 2);

                DateTime birthDate;
                if (DateTime.TryParseExact(year + "-" + month + "-" + day, "yyyy-MM-dd", null, System.Globalization.DateTimeStyles.None, out birthDate))
                {
                    int age = DateTime.Now.Year - birthDate.Year;
                    if (DateTime.Now.Month < birthDate.Month || (DateTime.Now.Month == birthDate.Month && DateTime.Now.Day < birthDate.Day))
                    {
                        age--;
                    }

                    if (age < 18)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('You must be at least 18 years old to create an account.');", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid identity number format.');", true);
                    return;
                }

                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("INSERT INTO Member_login (FullName, DateOfBirth, ContactNo, EmailID, Province, City, IdentityNumber, FullAddress, UserID, Password) VALUES (@FullName, @DateOfBirth, @ContactNo, @EmailID, @Province, @City, @IdentityNumber, @FullAddress, @UserID, @Password)", con);
                    cmd.Parameters.AddWithValue("@FullName", TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@DateOfBirth", dob);
                    cmd.Parameters.AddWithValue("@ContactNo", TextBox1.Text.Trim());
                    cmd.Parameters.AddWithValue("@EmailID", TextBox2.Text.Trim());
                    cmd.Parameters.AddWithValue("@Province", DropDownList1.SelectedItem.Value);
                    cmd.Parameters.AddWithValue("@City", TextBox6.Text.Trim());
                    cmd.Parameters.AddWithValue("@IdentityNumber", TextBox7.Text.Trim()); // Store the identity number as a string
                    cmd.Parameters.AddWithValue("@FullAddress", TextBox9.Text.Trim());
                    cmd.Parameters.AddWithValue("@UserID", TextBox5.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", TextBox8.Text.Trim());
                    cmd.ExecuteNonQuery();
                    con.Close();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('You have successfully made an account.');", true);
                }
            }
            catch (Exception ex)
            {
                // Log the exception
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('An error occurred while creating your account.');", true);
            }
        }


        protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = IsValidEmail(args.Value);
        }

    }
}