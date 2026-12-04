<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<t:pageTemplate pageTitle="Users">
    <h1>Users</h1>
    <h2>This is the users page.</h2>
    <p>Welcome to the users page!</p>
    <div class="container text-center">
        <c:forEach var="user" items="${users}">
            <div class="row">
                <div class="col">${user.username}</div>
                <div class="col">${user.email}</div>
            </div>
        </c:forEach>
        <c:if test="${pageContext.request.isUserInRole('WRITE_USERS')}">
            <a href="${pageContext.request.contextPath}/AddUser" class="btn btn-primary btn-lg">Add User</a>
        </c:if>
    </div>
    <c:if test="${not empty invoices}">
        <h2>Invoices</h2>
            <c:forEach var="username" items="${invoices}"> var status="status">
                ${status.index + 1}.${username}
                  <br/>
            </c:forEach>
    </c:if>
</t:pageTemplate>