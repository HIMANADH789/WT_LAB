<jsp:useBean id="student" class="StudentBean" scope="request"/>

Name: <jsp:getProperty name="student" property="name"/><br>
Email: <jsp:getProperty name="student" property="email"/>