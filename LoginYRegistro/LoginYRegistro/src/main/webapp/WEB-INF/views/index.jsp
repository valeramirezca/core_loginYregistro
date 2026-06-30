<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login y Registro</title>
<link rel="stylesheet" href="/css/styles.css">
</head>
<body>

	<div class="contenedor">

		<div class="formulario-caja">
			<h2>Registrarse</h2>
			<form:form action="/procesa/registro" method="POST" modelAttribute="usuario">

				<label>Nombre de usuario:</label>
				<form:input path="nombreUsuario" type="text" />
				<form:errors path="nombreUsuario" cssClass="error" />

				<label>Contraseña:</label>
				<form:input path="password" type="password" />
				<form:errors path="password" cssClass="error" />

				<label>Confirmar contraseña:</label>
				<form:input path="confirmarPassword" type="password" />
				<form:errors path="confirmarPassword" cssClass="error" />

				<label>Correo electronico:</label>
				<form:input path="correo" type="text" />
				<form:errors path="correo" cssClass="error" />

				<label>Nombre:</label>
				<form:input path="nombre" type="text" />
				<form:errors path="nombre" cssClass="error" />

				<label>Apellido:</label>
				<form:input path="apellido" type="text" />
				<form:errors path="apellido" cssClass="error" />

				<label>Fecha de nacimiento:</label>
				<form:input path="fechaNacimiento" type="date" />
				<form:errors path="fechaNacimiento" cssClass="error" />

				<button type="submit">Registrarse</button>

			</form:form>
		</div>

		<div class="formulario-caja">
			<h2>Login</h2>
			<form:form action="/procesa/login" method="POST" modelAttribute="usuarioLogin">

				<label>Correo electronico:</label>
				<form:input path="correo" type="text" />
				<form:errors path="correo" cssClass="error" />

				<label>Contraseña:</label>
				<form:input path="password" type="password" />
				<form:errors path="password" cssClass="error" />

				<button type="submit">Login</button>

			</form:form>
		</div>

	</div>

</body>
</html>