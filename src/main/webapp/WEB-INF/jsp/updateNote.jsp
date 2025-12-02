<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>Edit Note</title>
</head>
<body>

	<h1>Edit Note</h1>

	<!-- note object is sent from controller -->
	<form action="/update/${note.id}" method="post">
		Title: <br> <input type="text" name="title" value="${note.title}"
			required><br>
		<br> Content: <br>
		<textarea name="content" rows="4" cols="40">${note.content}</textarea>
		<br>
		<br> <input type="submit" value="Update">
	</form>

	<br>
	<a href="/">Back to All Notes</a>

</body>
</html>