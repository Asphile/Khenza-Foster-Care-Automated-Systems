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
    public partial class WebForm17 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                string userId = txtUserId.Text.Trim();

                if (!string.IsNullOrEmpty(userId))
                {
                    string selectedChildren = string.Empty;
                    foreach (ListItem item in CheckBoxList1.Items)
                    {
                        if (item.Selected)
                        {
                            selectedChildren += item.Text + ", ";
                        }
                    }

                    selectedChildren = selectedChildren.TrimEnd(',', ' ');

                    SqlConnection con = new SqlConnection(strcon);
                    con.Open();
                    SqlCommand cmd = new SqlCommand("UPDATE Adopt_forms SET ChildSelect = @ChildSelect WHERE UserID = @UserID", con);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ChildSelect", selectedChildren);
                    cmd.ExecuteNonQuery();
                    con.Close();

                    Response.Write("<script>alert('Adoption request submitted successfully!');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Please enter User ID');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }

        }
    }
}