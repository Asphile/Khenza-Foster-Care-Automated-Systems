using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Khenza_Foster_Care_Automated_Systems
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (Session["attemptCount"] == null)
            {
                Session["attemptCount"] = 0;
                Session["lockoutTime"] = DateTime.Now;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();

                    // Check if the account is locked
                    if ((int)Session["attemptCount"] >= 3)
                    {
                        DateTime lockoutTime = (DateTime)Session["lockoutTime"];
                        TimeSpan timeElapsed = DateTime.Now - lockoutTime;

                        if (timeElapsed.TotalSeconds < 120) // 120 seconds = 2 minutes
                        {
                            double timeRemaining = 120 - timeElapsed.TotalSeconds;
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Your account is locked. Please try again in " + timeRemaining.ToString("F0") + " seconds.');", true);
                            return;
                        }
                        else
                        {
                            Session["attemptCount"] = 0;
                        }
                    }

                    SqlCommand cmd = new SqlCommand("SELECT * FROM Member_login WHERE UserID = @UserID AND Password = @Password", con);
                    cmd.Parameters.AddWithValue("@UserID", TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", TextBox1.Text.Trim());
                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.HasRows)
                    {
                        while (dr.Read())
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "redirect", "alert('Login successful'); window.location.href='UserHome.aspx';", true);
                            Session["username"] = dr["UserID"].ToString();
                            Session["fullname"] = dr["FullName"].ToString();
                            Session["role"] = "user";
                            Session["status"] = dr["account_states"].ToString();
                            Session["attemptCount"] = 0; // Reset the attempt count
                        }
                    }
                    else
                    {
                        int attemptCount = (int)Session["attemptCount"];
                        attemptCount++;

                        if (attemptCount >= 3)
                        {
                            Session["lockoutTime"] = DateTime.Now;
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid credentials. Your account will be locked for 2 minutes.');", true);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid credentials. You have " + (3 - attemptCount) + " attempts remaining.');", true);
                        }

                        Session["attemptCount"] = attemptCount;
                    }
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }

        }
    }
}