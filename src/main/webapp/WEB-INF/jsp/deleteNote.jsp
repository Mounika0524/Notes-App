<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>Delete Note</title>
</head>
<body>
	<h1>Delete Note</h1>
	<p>Are you sure you want to delete this note?</p>
	
	<p>
        <b>ID:</b> ${note.id} <br>
        <b>Title:</b> ${note.title}
    </p>

	<form action="/delete/${note.id}" method="post">
        <input type="submit" class="btn-delete" value="Yes, Delete">
    </form>

	<a href="/" class="btn-cancel">Cancel</a>
</body>
</html>