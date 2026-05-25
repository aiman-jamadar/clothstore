<%-- 
    Document   : message
    Created on : 10 Oct, 2024, 6:54:23 AM
    Author     : Aiman Jamadar
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    h5{
         
    font-size: 32px;
    font-weight: 500;
    color:black;
     margin: 0;
    padding: 0;
    }
</style>
<% 
String message=(String)session.getAttribute("message");
if(message!=null)
{
    //out.println(message);
 %>
   
 <h5><%= message %></h5>
  
    <%
    session.removeAttribute("message");
}
%> 