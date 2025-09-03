<%@page import="com.helper.*"%>
<%@page import="org.hibernate.Session"%>
<%@page import="com.entites.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>
 <%@include file="all_js_css.jsp"%>
</head>
<body>
 <div class="container-fluid bg">
    
    <%@include file="navbar.jsp"%>
    
     <h1>Edit your notes </h1>
     <br>
     <%
     int noteId=Integer.parseInt(request.getParameter("note_id").trim());
     Session s=FactoryProvider.getFactory().openSession();
     
     Note note=(Note)s.get(Note.class,noteId);
     
     %>
     
   <form action="UpdateServlet" method="post">
   
   <input value="<%=note.getId() %>" name="noteId" type="hidden"/>
    
  <div class="form-group">
    <label for="title">Note Title</label>
    <input required type="text" 
    name="title" class="form-control" 
    id="title" aria-describedby="emailHelp" placeholder="Enter Title"
    value="<%= note.getTitle() %>"/>
  </div>
  
  
  <div class="form-group">
    <label for="content">Note Content</label>
    <textarea required id="content" 
    name="content" 
    placeholder="Enter your content here " 
    class="form-control" 
    style="height:300px;"><%=note.getContent() %>
    </textarea>
    
    
  </div>
  
  <button type="submit" class="btn btn-success">Save your note</button>
</form>
    </div>

</body>
</html>