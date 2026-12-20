<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Universidade Sul Americana</title>
<link rel="stylesheet" type="text/css" href="css/layout.css">
<style rel="stylesheet">

html, body
{
	margin: 0;
	padding: 0;
}

.container > * {
	color: #F8F9FA;
	padding: 0 20px 0 20px;
}	

.container {
	display: grid;
	grid-template-columns: minmax(0,1fr);
	grid-template-rows: auto auto auto auto auto ;
	font-family: "PT Sans", sans-serif;
}

.principal {
	position: relative;
	grid-column: 1 / -1;
	grid-row: 3 / 4;
	min-width: 0;
	padding: 0;
	height: clamp(280px, 45vw, 450px);         
	overflow: hidden;      
	display: flex;
	align-items: flex-end; 
}

.auxiliar 
{ 
	grid-column: 1; 
	grid-row: 2;
}

.principal img 
{
	width: 100%;
	height: clamp(380px, 60vw, 667px);
	object-fit: cover;
	transform: translateY(clamp(30px, 10vw, 120px));
	display: block;
}

.secondary
{
	grid-row: 4 / 5;
	grid-column: 1 / -1;
	display: grid; 
	grid-template-columns: 1fr 1fr 1fr; 
	grid-template-rows: repeat(4,auto);
}

.secondary h1 
{
	color: #780626;
	font-weight: 1000;
	letter-spacing: -1px;
	font-size: clamp(1.75rem, 4.5vw, 3rem);
	padding-top: clamp(16px, 3vw, 30px);
}

.secondary .text
{
	grid-column: 1 / -1;
	display: flex; 
	justify-content: center;
	align-content: center;
	text-align: center;
}

.secondary h3
{
	color: #780626;
	font-size: clamp(17px, 2vw, 22px);
}

.block
{
	margin: 0px 20px clamp(32px, 5vw, 66px) 20px;
}

.blocks
{
	margin: 20px 0px 0px 0px;
	grid-column: 1 / -1;
	display: grid; 
	grid-template-columns: repeat(3, 1fr);
}

.img-block
{
	height: clamp(200px, 25vw, 300px);
	width: auto;
	overflow: hidden;
}

.img-block img 
{
	width: 100%;
	height: 100%;
	object-fit: cover;
	object-position: center;
	display: block;
}

.secondary hr 
{
	grid-column: 1 / -1;
	height: 2px;
	background-color: #c7c7c7;
	margin: 0px 20px 0px 20px;
	border: none;
	box-shadow: none;
}

.block.two 
{
	grid-column: 2 / 3;
}

.block.three
{
	grid-column: 3 / 4;
}

.hero-card {
	position: absolute;
	bottom: clamp(16px, 3vw, 30px);
	z-index: 2;
	background-color: #1f1f1f;
	color: #F8F9FA;
	padding: clamp(16px, 2.5vw, 24px) clamp(18px, 3vw, 30px);
	max-width: clamp(250px, 45vw, 420px);
	box-sizing: border-box;
}

.hero-card h2 {
	margin: 0 0 10px 0;
	font-size: clamp(1.2rem, 2.5vw, 1.6rem);
	font-family: "Libre Baskerville", serif;
}

.hero-card p {
	margin: 0 0 15px 0;
	font-size: clamp(0.6rem, 1.5vw, 1rem);
	line-height: 1.4;
}

.hero-card a {
	color: #ffffff;
	font-weight: bold;
	font-size: clamp(0.875rem, 1.5vw, 1rem);
	text-decoration: none;
	border-bottom: 1px solid #ffffff;
	padding-bottom: 2px;
}

.secondary .text-p p
{
	justify-self: end;
	grid-column: 1 / -1;
	margin-right: 20px;
	font-size: clamp(12px, 1.4vw, 14px);
	font-weight: bold;
}

.secondary .text-p p a
{
	text-decoration: none;
	color: #780626;
}

.secondary .text-p
{
	grid-column: 1 / -1;
	justify-self: end;
}

.secondary .text-p p
{
	margin-right: 20px;
	font-size: clamp(12px, 1.4vw, 14px);
	font-weight: bold;
}

.black-banner
{
	grid-column: 1 / -1;
	background-color: #000000;
	display: flex;
	align-items: center;
	text-align: center;
	justify-content: center;
	justify-items: center;
	padding: 20px 0px 0 0px;
	margin-left: -20px;
	margin-right: -20px;
	margin-top: clamp(48px, 8vw, 124px);
}

.black-banner h1
{
	font-family: "Oswald", sans-serif;
	font-weight: 700;
	color: #ffffff;
	text-transform: uppercase;
}

.black-banner p
{
	max-width: 900px;
	font-size: clamp(14px, 1.4vw, 16px);
	line-height: 1.5;
}

.black-buttons 
{
	display: flex;
	gap: clamp(16px, 3vw, 40px);
	justify-content: center;
	padding-top: 20px;
	padding-bottom: clamp(36px, 5vw, 60px);
}

.black-buttons button
{
	padding: clamp(12px, 1.5vw, 15px) clamp(16px, 2vw, 20px);
	border: 2px solid #ffffff;
	background-color: #780626;
}

.black-buttons button a 
{
	text-decoration: none;
	color: #ffffff;
	font-size: clamp(16px, 2vw, 22px);
	font-weight: 700;
	font-family: "Oswald", sans-serif;
}


/* Breakpoint para tablets */
@media all and (max-width: 60em) {
	.blocks {
		grid-template-columns: repeat(2, 1fr);
	}

	.block.two,
	.block.three {
		grid-column: auto;
	}
}

/* Breakpoint para celulares */
@media all and (max-width: 36em) {

	.principal {
		height: 65vh;
	}

	.principal img {
		height: 100%;
		transform: none;
	}
	.blocks {
		grid-template-columns: 1fr;
	}

	.block {
		margin: 0px 0px 32px 0px;
	}
	
	
	.black-buttons {
		flex-direction: column;
		align-items: center;
	}

	.black-buttons button {
		width: 100%;
		max-width: 300px;
	}
	
	.img-block {
		aspect-ratio: 1 / 1;
		width: 100%;
		max-width: 100%;
		height: auto;
		margin: 0 auto;
		overflow: hidden;
	}
	
	.black-banner
	{
		margin-top: 0px;
		padding-bottom: 48px;
	}
	
	.black-banner 
	{
		display: flex;
		flex-direction: column;
		justify-content: center;
		padding-right: 20px;
		padding-left: 20px;
		
	}

}

</style>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Arvo:ital,wght@0,400;0,700;1,400;1,700&family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Oswald:wght@200..700&display=swap');
</style>
</head>
<body>
<div class="container">
	<tags:topbar />
    
    <main class="principal">
		<img src="${pageContext.request.contextPath}/img/foto10.jpg" alt="Logo UAS">
		
		<div class="hero-card">
				<h2>Estude conosco!</h2>
				<p>Períodos de inscrição do próximo vestibular: 15/12/2026</p>
				<a href="${pageContext.request.contextPath}/estudante.jsp">Saiba mais</a>
		</div>
    </main>
    
    <section class="secondary">
    	<div class="text">
    	<h1>
    		NOVIDADES E EVENTOS
    	</h1>
    	</div>
    		
    	<div class="blocks">
    		<div class="block one">
    			<div class="img-block">
    				<img src="${pageContext.request.contextPath}/img/foto22.png" alt="foto do evento">
    			</div>
    			<h3>Estudantes apresentam músicas inspiradas em conceitos da Termodinâmica »</h3>
    		</div>
    		<div class="block two">
    			<div class="img-block">
    				<img src="${pageContext.request.contextPath}/img/foto20.png" alt="foto do evento">
    			</div>
    			<h3>Design em foco: UAS promove ciclo de eventos abertos ao público »</h3>
    		</div>
    		
    		<div class="block three">
    			<div class="img-block">
    				<img src="${pageContext.request.contextPath}/img/foto21.png" alt="foto do evento">
    			</div>
    			<h3>Dia Mundial da Filosofia: O filósofo que quis a filosofia para além da universidade »</h3>
    		</div>
    	</div>
    	
    	 <hr>
    	 
    	 <div class="text-p">
    	 	<p><a href="${pageContext.request.contextPath}/noticias-eventos.jsp">MAIS EVENTOS E NOTICIAS »</a></p>
    	 </div>
    	 
    	<div class="black-banner">
			<div>
				<h1>Agende Sua Visita</h1>
				<p>Conheça mais de perto nosso campus no centro de São Paulo. Nossas opções de visita facilitam entender como a Carolina do Sul se alinha aos seus objetivos e ao seu estilo de vida. Vem com um grupo grande? Agende uma visita em grupo ao campus. Tem pouco tempo? Explore o local por conta própria com a opção de visita autoguiada.</p>
				<div class="black-buttons">
					<button><a href="">VISITA INDIVIDUAL »</a></button>
					<button><a href="">VISITAS EM GRUPO »</a></button>
					<button><a href="">VISITAS GUIADAS »</a></button>
				</div>
			</div>	
	</div>
    	
    </section>
    
    
    
    
    <tags:footer />
</div>
</body>
</html>