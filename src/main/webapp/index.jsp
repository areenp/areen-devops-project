<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <title>DevOps Learning Registration</title>
  <style>
    body { font-family: Arial, sans-serif; background: #f4f6f9; display: flex; justify-content: center; margin-top: 50px; }
    .box { background: #fff; padding: 25px 30px; border-radius: 6px; width: 380px; box-shadow: 0 2px 8px rgba(0,0,0,0.12); }
    h2 { margin-top: 0; font-size: 20px; }
    input { width: 100%; padding: 8px; margin: 6px 0 12px; box-sizing: border-box; }
    button { width: 100%; padding: 10px; background: #1f6feb; color: #fff; border: none; border-radius: 4px; cursor: pointer; }
    .msg { margin-top: 12px; color: green; font-weight: bold; }
  </style>
</head>
<body>
  <div class="box">
    <h2>New user Register for DevOps Learning</h2>
    <p>Please fill in this form to create an account.</p>
    <form method="post">
      <label>Enter Name</label>
      <input type="text" name="name" placeholder="Enter Full Name" required>
      <label>Enter Mobile</label>
      <input type="text" name="mobile" placeholder="Enter Mobile Number" required>
      <label>Enter Email</label>
      <input type="email" name="email" placeholder="Enter Email" required>
      <label>Password</label>
      <input type="password" name="password" placeholder="Enter Password" required>
      <button type="submit">Register</button>
    </form>
    <%
      String regName = request.getParameter("name");
      if (regName != null && !regName.trim().isEmpty()) {
    %>
      <div class="msg">Registered successfully: <%= regName %>!</div>
    <%
      }
    %>
  </div>
</body>
</html>
