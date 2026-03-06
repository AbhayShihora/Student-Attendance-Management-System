using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Project_Attendance_System.Files
{
    public partial class Update_Subject2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            LoadFacultyDropdown();

            if (!IsPostBack)
            {
                int subjectId = Convert.ToInt32(Request.QueryString["Id"]);
                BindForm(subjectId);
            }
        }
        private void LoadFacultyDropdown()
        {
            string connectionString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\SEM-5\\Project\\Project_Attendance_System\\App_Data\\Attendance_System.mdf;Integrated Security=True";
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT unm FROM [user]", conn);
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    ddlSub_teacher.Items.Add(new ListItem(reader["unm"].ToString()));
                }
            }
        }
        private void BindForm(int subjectId)
        {
            string connectionString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\SEM-5\\Project\\Project_Attendance_System\\App_Data\\Attendance_System.mdf;Integrated Security=True";
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlCommand command = new SqlCommand("SELECT * FROM Subject WHERE Id = @Id;", con);

                command.Parameters.AddWithValue("@Id", subjectId);

                using (SqlDataReader reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        txtSub_code.Text = reader["sub_code"].ToString();
                        txtSub_name.Text = reader["sub_name"].ToString();
                        ddlSub_teacher.Text = reader["sub_teacher"].ToString();
                        ddlClass.Text = reader["sub_class"].ToString();
                        ddlSem.Text = reader["sub_sem"].ToString();
                        ddlDiv.Text = reader["sub_div"].ToString();
                    }
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int subjectId = Convert.ToInt32(Request.QueryString["Id"]);
            UpdateTeacher(subjectId);
        }
        private void UpdateTeacher(int subjectId)
        {
            string connectionString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=E:\\SEM-5\\Project\\Project_Attendance_System\\App_Data\\Attendance_System.mdf;Integrated Security=True";
            string query = "UPDATE Subject SET sub_code = @sub_code, sub_name = @sub_name, sub_teacher = @sub_teacher, sub_class = @class, sub_sem = @sem, sub_div = @div WHERE Id =" + subjectId;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                using (SqlCommand command = new SqlCommand(query, con))
                {

                    command.Parameters.AddWithValue("@sub_code", txtSub_code.Text);
                    command.Parameters.AddWithValue("@sub_name", txtSub_name.Text);
                    command.Parameters.AddWithValue("@sub_teacher", ddlSub_teacher.SelectedValue);
                    command.Parameters.AddWithValue("@class", ddlClass.SelectedValue);
                    command.Parameters.AddWithValue("@sem", ddlSem.SelectedValue);
                    command.Parameters.AddWithValue("@div", ddlDiv.SelectedValue);
                    command.Parameters.AddWithValue("@Id", subjectId);

                    command.ExecuteNonQuery();
                }
                Response.Redirect("Manage_Subject.aspx");
            }
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Manage_Subject.aspx");
        }
    }
}