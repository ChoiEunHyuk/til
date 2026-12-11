<%@ page contentType="text/plain; charset=UTF-8" %>
hello from Tomcat (dynamic)
now        = <%= new java.util.Date() %>
remoteAddr = <%= request.getRemoteAddr() %>
X-Forwarded-For = <%= request.getHeader("X-Forwarded-For") %>
Host       = <%= request.getHeader("Host") %>
