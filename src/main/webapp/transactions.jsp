<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%String account=request.getParameter("account");if(account==null)account="";%>
<!DOCTYPE html><html><head><title>Transaction History</title><link rel="stylesheet" href="assets/css/style.css"></head><body><%@ include file="includes/header.jsp" %>
<div class="container"><div class="card"><h1>Transaction History</h1>
<form method="get" style="display:flex;max-width:430px"><input name="account" value="<%=account%>" placeholder="Filter by account number"><button>Search</button></form><br>
<table><tr><th>Reference</th><th>Account</th><th>Type</th><th>Amount</th><th>Date</th><th>Description</th></tr>
<%try(Connection con=getConnection();PreparedStatement ps=con.prepareStatement("SELECT t.*,a.account_number FROM transactions t JOIN accounts a ON t.account_id=a.account_id WHERE (?='' OR a.account_number=?) ORDER BY t.transaction_id DESC")){
ps.setString(1,account);ps.setString(2,account);try(ResultSet rs=ps.executeQuery()){while(rs.next()){%>
<tr><td><%=rs.getString("reference_number")%></td><td><%=rs.getString("account_number")%></td><td><%=rs.getString("transaction_type")%></td><td>₹<%=rs.getBigDecimal("amount")%></td><td><%=rs.getTimestamp("transaction_date")%></td><td><%=rs.getString("description")%></td></tr>
<%}}}catch(Exception e){%><tr><td colspan="6">Could not load transactions.</td></tr><%}%>
</table></div></div></body></html>
