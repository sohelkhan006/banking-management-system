<%@ page import="java.sql.*" %>
<%@ page import="com.banking.util.PasswordUtil" %>
<%@ include file="includes/db.jsp" %>
<%
String error = "";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    try (Connection con = getConnection();
         PreparedStatement ps = con.prepareStatement(
             "SELECT admin_id, password_hash FROM admin WHERE username=? AND status='ACTIVE'")) {
        ps.setString(1, username.trim());
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next() && PasswordUtil.hash(password).equals(rs.getString("password_hash"))) {
                session.setAttribute("adminId", rs.getInt("admin_id"));
                session.setAttribute("adminUsername", username);
                response.sendRedirect("dashboard.jsp");
                return;
            }
        }
        error = "Invalid username or password.";
    } catch (Exception e) {
        error = "Database connection failed. Check includes/db.jsp.";
    }
}
%>
<!DOCTYPE html><html><head><title>Admin Login</title><link rel="stylesheet" href="assets/css/style.css"></head>
<body><div class="container" style="max-width:430px;margin-top:9vh"><div class="card">
<h1>Banking Management System</h1><p class="small">Administrator Login</p>
<% if(!error.isEmpty()) { %><div class="message error"><%=error%></div><% } %>
<form method="post">
<label>Username</label><input name="username" required>
<label>Password</label><input type="password" name="password" required>
<button type="submit">Login</button>
</form>
<p class="small">Demo credentials: admin / admin123</p>
</div></div></body></html>
