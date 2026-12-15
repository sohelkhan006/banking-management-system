<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
 try(Connection con=getConnection();PreparedStatement ps=con.prepareStatement("DELETE FROM customers WHERE customer_id=? AND NOT EXISTS (SELECT 1 FROM accounts WHERE customer_id=?)")){
  int id=Integer.parseInt(request.getParameter("id"));ps.setInt(1,id);ps.setInt(2,id);ps.executeUpdate();
 }catch(Exception e){}
}
response.sendRedirect("customer-list.jsp");
%>
