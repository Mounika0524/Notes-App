<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<html>
<head>
<title>Add Note</title>
</head>
<body>
	<h1>Add New Note</h1>

    <form action="/save" method="post">
        <label>Title:</label>
        <input type="text" name="title" required>

        <label>Content:</label>
        <textarea name="content" rows="4"></textarea>

        <input type="submit" value="Save">
    </form>

    <a href="/" class="back-link">Back to All Notes</a>
</body>
</html>