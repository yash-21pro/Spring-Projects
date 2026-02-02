<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>


<!doctype html>
<html lang="en">
<head>
<!-- Required meta tags -->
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
<body class="" style="background: #e2e2e2;">


	<div class="container mt-4">
		<div class="row">
			<div class="col-md-8 offset-md-2">
				<div class="card">
					<div class="card-body">
						<h3 class="text-center">Complex Form</h3>
						<div class="alert alert-danger" role="alert">

							<form:errors path="student.*" />

						</div>
						<form action="handleform" method="post">
							<div class="form-group mt-3">
								<label for="exampleInputEmail1">Your Name</label> <input
									name="name" type="text" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp"
									placeholder="Enter Name"> <small id="emailHelp"
									class="form-text">We'll never share your email with
									anyone else.</small>
							</div>
							<div class="form-group mt-3">
								<label for="exampleInputEmail1">Your id</label> <input name="id"
									type="text" class="form-control" id="exampleInputEmail1"
									aria-describedby="emailHelp" placeholder="Enter ID">
							</div>
							<div class="form-group mt-3">
								<label for="exampleInputEmail1">Your DOB</label> <input
									name="date" type="text" class="form-control"
									id="exampleInputEmail1" aria-describedby="emailHelp"
									placeholder="dd/MM/yyyy">
							</div>
							<div class="form-group mt-3">
								<label for="exampleFormControlSelect1">Select Courses </label> <select
									name="courses" class="form-control" id="exampleInputEmail1"
									aria-describedby="emailHelp" multiple>
									<option>Java</option>
									<option>Python</option>
									<option>c++</option>
									<option>Django</option>
									<option>spring framework</option>
									<option>Spring Boot</option>
								</select>
							</div>
							<div class="form-group mt-3">
								<span class="mr-3"> select gender</span>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="gender"
										id="inlineRadio1" value="male"><label
										class="form-check-label" for="inlineRadio1">Male</label>
								</div>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="gender"
										id="inlineRadio2" value="female"><label
										class="form-check-label" for="inlineRadio2">Female</label>
								</div>

							</div>
							<div class="form-group mt-3">
								<label for="">select type</label><select class="form-control"
									name="type">
									<option value="oldstudent">Old Student</option>
									<option value="normalstudent">Normal Student</option>
								</select>
							</div>

							<div class="card">
								<div class="card-body">
									<p>Your Address</p>
									<div class="form-group">
										<input name="address.street" type="text" class="form-control"
											placeholder="Enter street">
									</div>
									<div class="form-group">
										<input name="address.city" type="text" class="form-control"
											placeholder="Enter city">
									</div>
								</div>
							</div>

							<div class="container text-center">
								<button type="submit" class="btn btn-primary">submit</button>
							</div>

						</form>
					</div>
				</div>
			</div>
		</div>
	</div>


	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
		crossorigin="anonymous"></script>


</body>
</html>