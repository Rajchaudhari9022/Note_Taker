<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Add Notes</title>

<%@include file="all_js_css.jsp"%>
</head>
<body>
<div class="container-fluid bg">
    
    <%@include file="navbar.jsp"%>
    
    <h1>Add Notes</h1>
    
    <!-- this is add Form -->
    
    <form action="SaveNoteServlet" method="post">
    
  <div class="form-group">
    <label for="title">Note Title</label>
    <input required type="text" name="title" class="form-control" id="title" aria-describedby="emailHelp">
  </div>
  
  
  <div class="form-group">
    <label for="content">Note Content</label>
    <textarea required id="content" name="content" placeholder="Enter your content here " class="form-control" style="height:300px;"></textarea>
    
    
  </div>
  
  <button type="submit" class="btn btn-primary">Add</button>
</form>
    </div>
    
</body>
</html>