<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%String q=request.getParameter("q");if(q==null)q="";%>
<!DOCTYPE html><html><head><title>Customers</title><link rel="stylesheet" href="assets/css/style.css"><script src="assets/js/validation.js"></script></head><body><%@ include file="includes/header.jsp" %>
<div class="container"><div class="card"><h1>Customer Management</h1><%if("1".equals(request.getParameter("success"))){%><div class="message">Customer saved successfully.</div><%}%>
<div class="actions"><a class="btn" href="customer-add.jsp">Add Customer</a><form method="get" style="display:flex;max-width:400px"><input name="q" value="<%=q%>" placeholder="Search name/email/mobile"><button>Search</button></form></div><br>
<table><tr><th>ID</th><th>Name</th><th>Email</th><th>Mobile</th><th>Actions</th></tr>
<%try(Connection con=getConnection();PreparedStatement ps=con.prepareStatement("SELECT * FROM customers WHERE full_name LIKE ? OR email LIKE ? OR mobile LIKE ? ORDER BY customer_id DESC")){
String v="%"+q+"%";ps.setString(1,v);ps.setString(2,v);ps.setString(3,v);try(ResultSet rs=ps.executeQuery()){while(rs.next()){%>
<tr><td><%=rs.getInt("customer_id")%></td><td><%=rs.getString("full_name")%></td><td><%=rs.getString("email")%></td><td><%=rs.getString("mobile")%></td><td class="actions"><a class="btn" href="customer-add.jsp?id=<%=rs.getInt("customer_id")%>">Edit</a>
<form method="post" action="customer-delete.jsp" onsubmit="return confirmDelete()"><input type="hidden" name="id" value="<%=rs.getInt("customer_id")%>"><button class="danger">Delete</button></form></td></tr>
<%}}}catch(Exception e){%><tr><td colspan="5">Could not load customers.</td></tr><%}%>
</table></div></div></body></html>
