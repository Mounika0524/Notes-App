<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>All Notes</title>
</head>
<body>

	<h1>All Notes</h1>

	<a href="add">Add New Note</a>
	<br>
	<br>

	<!-- notes is a List<Note> coming from the controller -->
	<c:forEach var="note" items="${notes}">
		<p>
			<b>ID:</b> ${note.id} <br> <b>Title:</b> ${note.title} <br>
			<a href="edit/${note.id}">Edit</a> <a href="delete/${note.id}">Delete</a>
		</p>
		<hr>
	</c:forEach>

</body>
</html>