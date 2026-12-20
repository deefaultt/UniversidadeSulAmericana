<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<style>

html, body
{
	margin: 0;
	padding: 0;
	font-family: 'Source Sans 3', 'Source Sans Pro', sans-serif;
}

.login-container
{
	display: grid;
	grid-template-columns: 1fr 1fr 1fr;
	grid-template-rows: 0.9fr 3fr 0.4fr;
	min-height: 100vh;
	background-color: #e8e8e8;
}

.form-container 
{
	grid-area: 2 / 2 / 3 / 3;
	background-color: #ffffff;
	  border: 1px solid #d9d9d9;
	  border-radius: 6px;
	  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
	  padding-left: 32px;
	  align-self: center;
	  padding-bottom: 40px;
	
}


.forms-center button
{
	background-color: #f9f9f9; /* Cinza quase branco */
  	border: 1px solid #cccccc;
  	border-radius: 6px;
  	box-shadow: inset 0 1px 0 #ffffff, 0 1px 2px rgba(0, 0, 0, 0.04);
 	padding: 8px 8px 8px 8px;
 	width: 90px;
 	color: #999999;
 	font-weight: 500; font-size: 12px;
}

.titulo-grupo {
    padding-top: 26px;
    padding-bottom: 18px;
}

.titulo-grupo h1,
.titulo-grupo h2 {
    color: #000000;
    font-size: 28px;
    font-weight: 700;
    margin: 0;
    padding: 0;
    line-height: 1.2; /* Reduz o espaçamento vertical entre as linhas */
}

.eletronic-email,
.senha
{
	display: flex;
	flex-direction: column;
	padding-right: 32px;
}

.eletronic-email input,
.senha input
{
	background-color: #f9f9f9; /* Cinza quase branco */
  	border: 1px solid #cccccc;
  	border-radius: 6px;
  	box-shadow: inset 0 1px 0 #ffffff, 0 1px 2px rgba(0, 0, 0, 0.04);
  	padding: 6px 0px 6px 6px;
  	 	color: #999999;
}

.forms-center
{
	gap: 20px;
	display: flex;
	flex-direction: column;
	padding-bottom: 0px;
}

.eletronic-email input:focus,
.senha input:focus {
    outline: none;
}

.mostrar-senha {
	align-self: flex-end;
	margin-top: 6px;
	font-size: 14px;
	color: #005ea2;
	text-decoration: underline;
	cursor: pointer;
	user-select: none;
}

.mostrar-senha:hover {
	color: #1a4480;
}

.footer
{
	background-color: #73000a ;
	grid-column: 1 / -1;
	grid-row: 3 / 4;
	margin-top: 20px;
	display: flex;
	justify-content: space-between;
	padding: 0px 12px 0px 12px;
	font-size: 12px; font-weight: bold;
	color: #ffffff;
}

.top
{
	background-color: #73000a;
	grid-column: 1 / -1;
	grid-row: 1  / 2;
	margin-bottom: 20px;
	display: flex;
	justify-content: center;
}

.top img {
	height: 50px;
	width: auto;
	display: block;
	padding-right: 8px;
}

.button-and-checkbox
{
	display: flex;
	justify-content: space-between;
	padding-right: 32px;
}


.logo {
	display: flex;
	align-items: center;
	position: relative;
}

.logo img {
	height: 60px;
	width: auto;
	display: block;
	padding-right: 8px;
	padding-top: 8px;
	padding-bottom: 8px;
}


.inside_logo {
	display: flex;
	flex-direction: column;
	justify-content: center;
	font-family: "Libre Baskerville", serif;
	color: #ffffff;
	padding-left: 14px; /* Espaço entre a linha e o texto */
	position: relative; /* Referência para posicionar a linha */
}

.inside_logo::before {
	content: "";
	position: absolute;
	left: 0;
	top: 50%;
	transform: translateY(-50%); /* Centraliza verticalmente em relação ao texto */
	width: 1px;
	height: 50px; /* Altura da linha */
	background-color: #ffffff;
}

.inside_logo h2,
.inside_logo h4 {
	margin: 0;
	padding: 0;
	line-height: 1.15;
}

.inside_logo h4:first-child {
	font-size: 10px;
	letter-spacing: 1px;
	font-weight: 400;
}

.inside_logo h2 {
	font-size: 18px;
	font-weight: 700;
	letter-spacing: 0.5px;
}

.inside_logo h4:last-child {
	font-size: 10px;
	font-weight: 400;
	margin-top: 2px;
}

.inside_logo
{
	color: #ffffff;
}

</style>
<style>
@import url('https://fonts.googleapis.com/css2?family=Source+Sans+3:wght@400;700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Arvo:ital,wght@0,400;0,700;1,400;1,700&family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Oswald:wght@200..700&display=swap');
</style>
</head>
<body>

	<div class="login-container">
		<div class="top">
			<div class="logo">
				<img src="${pageContext.request.contextPath}/img/gemini-svg.svg" alt="Logo UAS">
				<div class="inside_logo">
					<h4>UNIVERSIDADE</h4>
					<h2>SUL AMERICANA</h2>
					<h4>A melhor faculdade é sempre no Brasil.</h4>
				</div>
			</div>
		</div>
	
		<div class="form-container">
			<div class="titulo-grupo">
			    <h1>Portal do Professor (UASP)</h1>
			    <h2>Digite suas credenciais</h2>
			</div>
			
			<!-- Exibe mensagem de erro caso o login falhe -->
			<% if (request.getAttribute("erro") != null) { %>
				<p style="color: red;"><%= request.getAttribute("erro") %></p>
			<% } %>
			
			<!-- O action aponta para a URL da sua Servlet e o method="post" esconde a senha da URL -->
			<form action="${pageContext.request.contextPath}/LoginServlet" method="post" class="forms-center">
				<div class="eletronic-email">
					<label for="email">E-mail</label>
					<input type="email" id="email" name="email" required>
				</div>
				
				<div class="senha">
					<label for="password">Senha</label>
					<input type="password" id="password" name="senha" required>
				</div>
				
				<div class="button-and-checkbox">
					<button type="submit">ENTRAR</button>
					
					<div>
						<input type="checkbox" id="lembrar" name="lembrar" />
						<label for="lembrar">Lembrar-me</label>
					</div>
				</div>
				
			</form>
		</div>
		
		<div class="footer">
			<p>Feedback, comentários, sugestões? <a href="">Envie um e-mail</a></p>
			<p>© 2026 Universidade Sul Americana Portal do Professor</p>
		</div>
	</div>
</body>
</html>