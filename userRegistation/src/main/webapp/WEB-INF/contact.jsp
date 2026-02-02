<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@page isELIgnored="false" %>
<!doctype html>
<html lang="en">
<head>

<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">

<title>Hello, world!</title>
</head>
<body>
	<!-- <h1>Hello, world!</h1> -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
		crossorigin="anonymous"></script>

	<div class="container mt-5">
	<h3 class="container text-center">${Header} </h3>
	<p class=text-center> ${Desc} </p>
	
		<form action="processform" method="post">
			<div class="mt-5">
				<label for="exampleInputEmail1" class="form-label">Email
					address</label> <input type="email" class="form-control"
					id="exampleInputEmail1" aria-describedby="emailHelp" name="email">
				<div id="emailHelp" class="form-text">We'll never share your
					email with anyone else.</div>
			</div>
			<div class="mt-5">
				<label for="UserName" class="form-label">UserName</label> 
				<input type="text" 
				      class="form-control"
					  id="UserName" 
					  aria-describedby="emailHelp"
					  name="name">
				
			</div>
			<div class="mt-5">
				<label for=" UserPassword" class="form-label">UserPassword</label> 
				<input type="Password" 
				       class="form-control"
					   id="UserPassword"  
					   aria-describedby="password"
					   name="password">
				
			</div>
			
		<div class="container mt-5 text-center"> 
			<button type="submit" class="btn btn-success">Sign Up</button>
		</div>
		</form>

	</div>



</body>
</html>