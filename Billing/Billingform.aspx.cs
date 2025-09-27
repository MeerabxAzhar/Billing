using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Billing
{
    public partial class Billingform : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
        {
            Product pr = new Product();
            pr=pr.Getprodbyid(int.Parse(DropDownList2.SelectedValue));
            TextBox1.Text=pr.PPrice.ToString();
        }
    }
}