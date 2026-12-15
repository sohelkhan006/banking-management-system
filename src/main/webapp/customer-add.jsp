<%@ page import="java.sql.*" %><%@ include file="includes/db.jsp" %><%@ include file="includes/auth.jsp" %>
<%
String id=request.getParameter("id"), name="", dob="", gender="", email="", mobile="", address="", idType="PAN", idNo="", error="";
if(id!=null && !"".equals(id)){
 try(Connection con=getConnection();PreparedStatement ps=con.prepareStatement("SELECT * FROM customers WHERE customer_id=?")){
  ps.setInt(1,Integer.parseInt(id));try(ResultSet rs=ps.executeQuery()){if(rs.next()){name=rs.getString("full_name");dob=rs.getString("date_of_birth");gender=rs.getString("gender");email=rs.getString("email");mobile=rs.getString("mobile");address=rs.getString("address");idType=rs.getString("identity_type");idNo=rs.getString("identity_number");}}
 }catch(Exception e){error="Unable to load customer.";}
}
if("POST".equalsIgnoreCase(request.getMethod())){
 id=request.getParameter("id");name=request.getParameter("full_name").trim();dob=request.getParameter("date_of_birth");gender=request.getParameter("gender");email=request.getParameter("email").trim();mobile=request.getParameter("mobile").trim();address=request.getParameter("address").trim();idType=request.getParameter("identity_type");idNo=request.getParameter("identity_number").trim();
 try{
  if(!name.matches("[A-Za-z .'-]{2,60}"))throw new Exception("Enter a valid name.");
  if(!email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$"))throw new Exception("Enter a valid email.");
  if(!mobile.matches("[0-9]{10}"))throw new Exception("Mobile must be 10 digits.");
  if(address.length()<10)throw new Exception("Address must contain at least 10 characters.");
  if(java.sql.Date.valueOf(dob).after(new java.sql.Date(System.currentTimeMillis())))throw new Exception("Date of birth cannot be in the future.");
  try(Connection con=getConnection()){
   String sql=(id==null||id.isEmpty())?
    "INSERT INTO customers(full_name,date_of_birth,gender,email,mobile,address,identity_type,identity_number) VALUES(?,?,?,?,?,?,?,?)":
    "UPDATE customers SET full_name=?,date_of_birth=?,gender=?,email=?,mobile=?,address=?,identity_type=?,identity_number=? WHERE customer_id=?";
   try(PreparedStatement ps=con.prepareStatement(sql)){int i=1;ps.setString(i++,name);ps.setDate(i++,java.sql.Date.valueOf(dob));ps.setString(i++,gender);ps.setString(i++,email);ps.setString(i++,mobile);ps.setString(i++,address);ps.setString(i++,idType);ps.setString(i++,idNo);if(id!=null&&!id.isEmpty())ps.setInt(i,Integer.parseInt(id));ps.executeUpdate();}
  }
  response.sendRedirect("customer-list.jsp?success=1");return;
 }catch(Exception e){error=e.getMessage().contains("Duplicate")?"Email, mobile or identity number already exists.":e.getMessage();}
}
%>
<!DOCTYPE html><html><head><title>Customer Form</title><link rel="stylesheet" href="assets/css/style.css"></head><body><%@ include file="includes/header.jsp" %>
<div class="container"><div class="card"><h1><%=id==null?"Add Customer":"Edit Customer"%></h1>
<%if(!error.isEmpty()){%><div class="message error"><%=error%></div><%}%>
<form method="post"><input type="hidden" name="id" value="<%=id==null?"":id%>">
<label>Full Name</label><input name="full_name" value="<%=name%>" minlength="2" maxlength="60" required>
<label>Date of Birth</label><input type="date" name="date_of_birth" value="<%=dob%>" required>
<label>Gender</label><select name="gender" required><option value="">Select</option><%for(String g:new String[]{"Male","Female","Other"}){%><option <%=g.equals(gender)?"selected":""%>><%=g%></option><%}%></select>
<label>Email</label><input type="email" name="email" value="<%=email%>" required>
<label>Mobile</label><input name="mobile" value="<%=mobile%>" pattern="[0-9]{10}" maxlength="10" required>
<label>Address</label><textarea name="address" required><%=address%></textarea>
<label>Identity Type</label><select name="identity_type"><%for(String t:new String[]{"PAN","Aadhaar","Passport","Voter ID"}){%><option <%=t.equals(idType)?"selected":""%>><%=t%></option><%}%></select>
<label>Identity Number</label><input name="identity_number" value="<%=idNo%>" required>
<button>Save Customer</button></form></div></div></body></html>
