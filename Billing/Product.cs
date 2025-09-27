using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Billing
{
    public class Product
    {
        public int PId { get; set; }
        public string PName { get; set; }
        public int PPrice {  get; set; }
        public Product Getprodbyid(int id)
        {
            Product p = new Product();
            SqlConnection con = new SqlConnection("Data Source=.;Initial Catalog=billingdemo;User ID=sa;Password=***********;Encrypt=False");
            string query = "Select * from ProductDS where Productid=" + id;
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            SqlDataReader rdr=cmd.ExecuteReader(System.Data.CommandBehavior.CloseConnection);
            while(rdr.Read())
            {
                p.PId = int.Parse(rdr["Productid"].ToString());
                p.PName = rdr["Productname"].ToString();
                p.PPrice = int.Parse(rdr["Productprice"].ToString()) ;
            }
            return p;
        }
    }
}