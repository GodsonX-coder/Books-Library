<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%
    String formattedDate = "";
    try {
        String originalDate = request.getAttribute("book") != null ? ((models.Book)request.getAttribute("book")).getDate() : "";
        SimpleDateFormat originalFormat = new SimpleDateFormat("dd-MM-yyyy");
        SimpleDateFormat targetFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date parsedDate = originalFormat.parse(originalDate);
        formattedDate = targetFormat.format(parsedDate);
    } catch (Exception e) {
        formattedDate = "";
    }
%>

<!-- Inside the form -->
<form method="POST" action="${pageContext.request.contextPath}/editBook">
    <input type="hidden" name="id" value="${book.id}" />
    <label>Title:</label><input type="text" name="title" value="${book.title}" /><br/>
    <label>Author:</label><input type="text" name="author" value="${book.author}" /><br/>
    <label>Date:</label><input type="text" name="date" value="${book.date}" /><br/>
    <label>Genres:</label><input type="text" name="genres" value="${book.genres}" /><br/>
    <label>Characters:</label><input type="text" name="characters" value="${book.characters}" /><br/>
    <label>Synopsis:</label><textarea name="synopsis">${book.synopsis}</textarea><br/>
    <input type="submit" value="Update Book" />
</form>

