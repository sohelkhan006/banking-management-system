<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%
String error="";
if("POST".equalsIgnoreCase(request.getMethod())){
 try{
  int customerId=Integer.parseInt(request.getParameter("customer_id"));
  String type=request.getParameter("account_type");
  java.math.BigDecimal opening=new java.math.BigDecimal(request.getParameter("opening_balance"));
  if(opening.compareTo(java.math.BigDecimal.ZERO)<0)throw new Exception("Opening balance cannot be negative.");
  String accountNo="10"+System.currentTimeMillis();
  try(Connection con=getConnection();PreparedStatement ps=con.prepareStatement("INSERT INTO accounts(customer_id,account_number,account_type,opening_date,balance) VALUES(?,?,?,CURDATE(),?)")){
   ps.setInt(1,customerId);ps.setString(2,accountNo);ps.setString(3,type);ps.setBigDecimal(4,opening);ps.executeUpdate();
  }
  response.sendRedirect("account-list.jsp?created=1");return;
 }catch(Exception e){error="Unable to create account. Check the customer and amount.";}
}
%>
<!DOCTYPE html><html><head><title>Create Account</title><link rel="stylesheet" href="assets/css/style.css"></head><body><%@ include file="includes/header.jsp" %>
<div class="container"><div class="card"><h1>Create Bank Account</h1><%if(!error.isEmpty()){%><div class="message error"><%=error%></div><%}%>
<form method="post"><label>Select Customer</label><select name="customer_id" required><option value="">Choose customer</option>
<%try(Connection con=getConnection();Statement st=con.createStatement();ResultSet rs=st.executeQuery("SELECT customer_id,full_name FROM customers ORDER BY full_name")){while(rs.next()){%><option value="<%=rs.getInt(1)%>"><%=rs.getString(2)%> (ID <%=rs.getInt(1)%>)</option><%}}catch(Exception e){}%>
</select><label>Account Type</label><select name="account_type"><option>Savings</option><option>Current</option></select>
<label>Opening Balance</label><input type="number" name="opening_balance" min="0" step="0.01" value="0.00" required><button>Create Account</button></form></div></div></body></html>
