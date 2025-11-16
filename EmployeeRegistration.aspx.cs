using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace EmployeeManagement
{
    public partial class EmployeeRegistration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string dept = ddlDepartment.SelectedValue;
            string doj = txtDOJ.Text.Trim();
            string pass = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(dept) ||
                string.IsNullOrEmpty(doj) || string.IsNullOrEmpty(pass))
            {
                msg.ForeColor = System.Drawing.Color.Red;
                msg.Text = "Please fill all fields!";
                return;
            }

            string cs = "Server=MALLESH;Database=EmployeeRegistration;User Id=sa;Password=Mallesh@2256;";

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string query = @"INSERT INTO Employees (Name, Email, Phone, Department, DOJ, Password)
                         VALUES (@Name, @Email, @Phone, @Department, @DOJ, @Password)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@Department", dept);
                cmd.Parameters.AddWithValue("@DOJ", doj);
                cmd.Parameters.AddWithValue("@Password", pass);

                cmd.ExecuteNonQuery();
            }

            msg.ForeColor = System.Drawing.Color.Green;
            msg.Text = "Employee Registered Successfully!";
        }

    }
}