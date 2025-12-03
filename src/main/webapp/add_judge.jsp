<!DOCTYPE html>
<html>
<head>
<title>Add Judge</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body { background: #f2f4f7; font-family: 'Poppins'; }
.box {
    margin-top: 60px;
    padding: 30px;
    background: white;
    border-radius: 12px;
    box-shadow: 0px 5px 15px rgba(0,0,0,0.1);
}
</style>
</head>

<body>

<div class="container col-lg-6 box">
    <h3 class="text-center mb-4">Add New Judge</h3>

    <form action="AddJudgeServlet" method="post">

        <input type="hidden" name="role" value="judge">

        <div class="mb-3">
            <input type="text" class="form-control" name="fname" placeholder="First Name" required>
        </div>

        <div class="mb-3">
            <input type="text" class="form-control" name="lname" placeholder="Last Name" required>
        </div>

        <div class="mb-3">
            <input type="email" class="form-control" name="email" placeholder="Email Address" required>
        </div>

        <div class="mb-3">
            <input type="password" class="form-control" name="password" placeholder="Password" required>
        </div>

        <button class="btn btn-primary w-100">Add Judge</button>

    </form>
</div>

</body>
</html>
