<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<!DOCTYPE html><html><head><title>Accounts</title><link rel="stylesheet" href="assets/css/style.css"></head><body><%@ include file="includes/header.jsp" %>
<div class="container"><div class="card"><h1>Account Management</h1><a class="btn" href="account-add.jsp">Create Account</a><br><br>
<table><tr><th>Account Number</th><th>Customer</th><th>Type</th><th>Balance</th><th>Status</th></tr>
<%try(Connection con=getConnection();Statement st=con.createStatement();ResultSet rs=st.executeQuery("SELECT a.*,c.full_name FROM accounts a JOIN customers c ON a.customer_id=c.customer_id ORDER BY a.account_id DESC")){while(rs.next()){%>
<tr><td><%=rs.getString("account_number")%></td><td><%=rs.getString("full_name")%></td><td><%=rs.getString("account_type")%></td><td>₹<%=rs.getBigDecimal("balance")%></td><td><%=rs.getString("status")%></td></tr>
<%}}catch(Exception e){%><tr><td colspan="5">Could not load accounts.</td></tr><%}%>
</table></div></div></body></html>
