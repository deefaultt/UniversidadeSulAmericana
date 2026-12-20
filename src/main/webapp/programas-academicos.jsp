<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Universidade Sul Americana - Programas Acadêmicos</title>
<link rel="stylesheet" type="text/css" href="css/layout.css">
<style rel="stylesheet">

html, body
{
	margin: 0;
	padding: 0;
}

.container > * {
	color: #F8F9FA;
}	

.container {
	display: grid;
	grid-template-columns: minmax(0, 1fr);
	grid-template-rows: auto auto auto auto auto;
	font-family: "PT Sans", sans-serif;
}

.principal {
	grid-column: 1 / -1;
	grid-row: 3;
	display: grid; 
	grid-template-columns: 7fr 3fr; 
	grid-template-rows: auto;
	margin: 0;
	padding: 0;
	margin-bottom: clamp(32px, 5vw, 50px);
}

.principal .left-side 
{
	grid-column: 1 / 2;
	margin-right: clamp(20px, 4vw, 40px);
}

.principal .right-side 
{
	grid-column: 2 / 3; 
	margin-left: 20px;
	margin-right: 6px;
}

.principal h1 
{
	color: #780626;
	padding-left: 20px;
	font-family: "Inter", sans-serif;
	font-weight: 300;
	font-size: clamp(1.75rem, 4vw, 3rem);
}

.card-image 
{
	height: auto;
	width: auto;
}

.card-image img 
{
	width: calc(100% - 20px);
	height: clamp(220px, 35vw, 500px);
	object-fit: cover;
	object-position: center;
	display: block;
	margin-left: 20px;
}

.right-card
{
	background-color: #707070;	
	padding-bottom: clamp(24px, 3vw, 35px);
	margin-bottom: 20px;
}

.right-card > h1
{
	font-size: clamp(1.35rem, 2.5vw, 2rem);
	color: white;
	font-family: "Arvo", serif;
	padding-left: 20px;
	padding-right: 20px;
	margin-top: 0;
	margin-bottom: 18px;
	padding-top: clamp(24px, 3.5vw, 40px);
	font-weight: 700;
}

.right-card h2
{
	font-size: clamp(0.85rem, 1.2vw, 0.95rem);
	font-weight: 700;
	color: #FFFFFF;
	margin: 0 20px; 
	padding: 12px 0 12px 15px; 
	border-bottom: 1px solid #9E9E9E; 
}

.right-card > h2:first-of-type
{
	border-top: 1px solid #9E9E9E;
}

.right-bottom-card 
{
	background-color: #ededeb;
	padding: clamp(24px, 3vw, 35px) 20px;
}

.right-bottom-card h1 
{
	color: #222222;
	font-family: "Arvo", serif;
	font-weight: 700;
	font-size: clamp(1.3rem, 2.2vw, 1.8rem);
	margin: 0 0 15px 0;
	padding-left: 0;
}

.right-bottom-card ol 
{
	list-style: none;
	margin: 0;
	padding: 0;
}

.right-bottom-card li 
{
	border-top: 1px solid #D5D5D3;
	padding: 16px 0;
}

.right-bottom-card li:last-child 
{
	border-bottom: 1px solid #D5D5D3;
}

.right-bottom-card h2 
{
	color: #780626;
	font-family: "PT Sans", sans-serif;
	font-size: clamp(0.95rem, 1.3vw, 1.05rem);
	font-weight: 700;
	margin: 0 0 4px 0;
}

.right-bottom-card h3 
{
	color: #333333;
	font-family: "PT Sans", sans-serif;
	font-size: clamp(0.72rem, 1vw, 0.78rem);
	font-weight: 700;
	letter-spacing: 0.5px;
	margin: 0;
}

.card-image h2 
{
	color: #780626;
	font-size: clamp(1.2rem, 2vw, 1.5rem);
	padding-left: 20px;
}

.card-image p
{
	color: #000000;
	font-size: clamp(0.9rem, 1.3vw, 1rem);
	line-height: 1.45;
	padding-left: 20px;
	margin-bottom: clamp(20px, 3vw, 30px);
}

.card-image.one,
.card-image.two
{
	margin-bottom: clamp(32px, 5vw, 60px);
}

.card-image hr 
{
	margin-left: 20px;
	width: calc(100% - 20px);
}

/* Breakpoint para tablets e telas médias */
@media all and (max-width: 60em) {
	.principal {
		grid-template-columns: 1fr;
		gap: 32px;
	}

	.principal .left-side {
		grid-column: 1;
		margin-right: 20px;
	}

	.principal .right-side {
		grid-column: 1;
		margin: 0 20px;
	}
}

/* Breakpoint para celulares menores */
@media all and (max-width: 36em) {
	.principal .left-side {
		margin-right: 16px;
	}

	.principal .right-side {
		margin: 0 16px;
	}

	.principal h1,
	.card-image h2,
	.card-image p {
		padding-left: 16px;
	}

	.card-image img,
	.card-image hr {
		margin-left: 16px;
		width: calc(100% - 16px);
	}
}

</style>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Arvo:ital,wght@0,400;0,700;1,400;1,700&family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
</style>
</head>
<body>
<div class="container">
	<tags:topbar />
    
    <main class="principal">
    <div class="left-side">
		<h1>Programas Acadêmicos</h1>
		<div class="card-image one">
			<img src="${pageContext.request.contextPath}/img/foto13.jpg" alt="foto do evento">
			<h2>Editais 2027 para Programas de bolsas da Capes</h2>
			<p>A UAS, por meio da Reitoria de Extensão, Pesquisa, Pós-Graduação e Inovação, foi contemplado com mais dezenas bolsas de graduação. Consulte mais informações no edital nº 96 » </p>
			<hr>
		</div>
		<div class="card-image two">
			<img src="${pageContext.request.contextPath}/img/foto4.jpg" alt="foto do evento">
			<h2>UAS aprova novo benefício de intercâmbio a estudantes.</h2>
			<p>A UAS, por meio da Reitoria de Extensão, Pesquisa, Pós-Graduação e Inovação, foi contemplada com uma nova verba do governo estadual para novas vagas de intercâmbio!  Consulte mais informações no edital nº 107 » </p>
			<hr>
		</div>
	</div>
	
	<div class="right-side">
		<div class="right-card">
			<h1>Programas Acadêmicos</h1>
			<h2>Programas </h2>
			<h2>Conhecimento no Moodle</h2>
			<h2>Centros de Pesquisa</h2>
			<h2>UA Encontro Econômico</h2>
			<h2>Benefícios e Auxilios</h2>
			<h2>Suporte para Pesquisa</h2>
		</div>
		
	<div class="right-bottom-card">
		<h1>Eventos</h1>
		<ol>
			<li>
				<h2>Jantar para Formandos</h2>
				<h3>Março 14, 2027</h3>
			</li>
			<li>
				<h2>Simpósio Internacional de Inovação</h2>
				<h3>Abril 22, 2027</h3>
			</li>
			<li>
				<h2>Fórum de Economia e Mercado</h2>
				<h3>Maio 18, 2027</h3>
			</li>
			<li>
				<h2>Celebração dos Calouros</h2>
				<h3>Julho 21, 2027</h3>
			</li>
			<li>
				<h2>Mostra de Iniciação Científica</h2>
				<h3>Agosto 10, 2027</h3>
			</li>
			<li>
				<h2>Festa dos Egressos</h2>
				<h3>Setembro 14, 2027</h3>
			</li>
			<li>
				<h2>Feira de Carreiras e Estágios</h2>
				<h3>Outubro 05, 2027</h3>
			</li>
			<li>
				<h2>Congresso Sul-Americano de Pesquisa</h2>
				<h3>Novembro 12, 2027</h3>
			</li>
		</ol>
	</div>
	</div>
    </main>
    
    
    <tags:footer />
</div>
</body>
</html>