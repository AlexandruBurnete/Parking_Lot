<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<t:pageTemplate pageTitle="Users">
    <h1>Users</h1>
    <h2>This is the users page.</h2>
    <p>Welcome to the users page!</p>

    <form method="POST" action="${pageContext.request.contextPath}/Users">
        <div class="container text-center">
            <c:forEach var="user" items="${users}">
                <div class="row align-items-center mb-2">
                    <c:if test="${pageContext.request.isUserInRole('INVOICING')}">
                        <div class="col">
                            <input type="checkbox" name="user_ids" value="${user.id}"/>
                        </div>
                    </c:if>
                    <div class="col">${user.username}</div>
                    <div class="col">${user.email}</div>
                    <c:if test="${pageContext.request.isUserInRole('WRITE_USERS')}">
                        <div class="col">
                            <a class="btn btn-secondary"
                               href="${pageContext.request.contextPath}/EditUser?id=${user.id}"
                               role="button">Edit User</a>
                        </div>
                    </c:if>
                </div>
            </c:forEach>

            <c:if test="${pageContext.request.isUserInRole('WRITE_USERS')}">
                <a href="${pageContext.request.contextPath}/AddUser"
                   class="btn btn-primary btn-lg">Add User</a>
            </c:if>
        </div>

        <c:if test="${pageContext.request.isUserInRole('INVOICING')}">
            <button class="btn btn-secondary mt-3" type="submit">Invoice</button>
        </c:if>
    </form>

    <c:if test="${pageContext.request.isUserInRole('INVOICING')}">
        <c:if test="${not empty invoices}">
            <h2>Invoices</h2>
            <c:forEach var="username" items="${invoices}">
                ${username}<br/>
            </c:forEach>
        </c:if>
    </c:if>
</t:pageTemplate>