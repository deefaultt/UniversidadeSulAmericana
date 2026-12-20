<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Universidade Sul Americana - Visite</title>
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
	grid-template-rows: auto auto auto auto auto auto;
	font-family: "PT Sans", sans-serif;
}

.principal {
	grid-column: 1 / -1;
	grid-row: 3;
	display: grid; 
	grid-template-columns: 7fr 3fr; 
	grid-template-rows: auto;
}

.principal h1 
{
	color: #780626;
	font-family: "Inter", sans-serif;
	font-weight: 300;
	font-size: clamp(1.75rem, 4vw, 3rem);
}

.principal-img 
{
	grid-row: 1;	
	grid-column: 1 / 3;
	width: auto;
	max-height: 395px;
	margin-bottom: 60px;
	position: relative;
}

.banner-card 
{
	position: absolute;
	bottom: -45px; 
	left: 12%; 
	background-color: #780626; 
	padding: 0px 12px 0px 12px;
}

.banner-card h1 
{
	color: #FFFFFF;
	font-family: "Oswald", sans-serif;
	font-weight: 700;
	font-size: clamp(2rem, 5vw, 4rem);
	text-transform: uppercase; 
	margin: 0;
	padding: 0;
	letter-spacing: -1px;
}
	
.principal-img img 
{
	width: 100%;
	height: 100%;
	object-fit: cover;
	object-position: 50% 10%;
	display: block;
	margin: 0;
	padding: 0;
}
	
.principal-text 
{
	grid-row: 2;
	grid-column: 1 / 3;
	display: flex;
	justify-content: center;
	padding: 0 20px clamp(36px, 5vw, 60px) 20px;
}

.principal-text h2 
{
	font-family: "Arvo", serif;
	font-weight: 700; 
	color: #000000;
}

.principal-text p
{
	color: #000000;
}

.principal-text > div
{
	max-width: 750px;
	width: 100%;
}

.tags > p:first-of-type
{
	font-weight: 700;
	font-size: clamp(17px, 1.8vw, 20px);
	line-height: 1.5;
}

.tags p 
{
	font-size: clamp(15px, 1.5vw, 18px);
	line-height: 1.5;
}

.black-banner
{
	grid-row: 3;
	grid-column: 1 / -1;
	background-color: #000000;
	display: flex;
	align-items: center;
	text-align: center;
	justify-content: center;
	justify-items: center;
	padding: 20px 20px 0 20px;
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

.image-banner 
{
	grid-row: 4;
	grid-column: 1 / -1;
	height: clamp(340px, 50vw, 600px);
	position: relative;
}

.image-banner img
{
	width: 100%;
	height: 100%;
	object-fit: cover;
	display: block;
}

.img-card 
{
	position: absolute;
	right: 5%;                  
	top: 60%;                    
	transform: translateY(-50%); 
	width: min(500px, 90%);                
	min-height: clamp(190px, 25vw, 250px);
	height: auto;
	box-sizing: border-box;      
	background-color: #780626;
	background-image: url("${pageContext.request.contextPath}/img/texture.svg");
	padding: clamp(20px, 3vw, 32px);
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.img-card p
{
	color: #ffffff;
	font-size: clamp(13px, 1.3vw, 14px);
	font-weight: 600;
	padding-left: clamp(4px, 1.5vw, 15px);
}

.img-card h3
{
	font-family: "Libre Baskerville", serif;
	padding-top: clamp(8px, 1.8vw, 20px);
	line-height: 1.5;
	font-size: clamp(0.95rem, 1.4vw, 1.1rem);
	padding-left: clamp(4px, 1.5vw, 15px);
}

.final-help
{
	grid-row: 6;
	grid-column: 1 / 3;
	display: flex;
	text-align: center;
	justify-items: center;
	justify-content: center;
	padding: clamp(36px, 5vw, 60px) 20px 0 20px;
	margin-bottom: clamp(44px, 6vw, 80px);
}

.final-help h1
{
	font-weight: 700;
	font-family: "Oswald", sans-serif;
}

.final-help p
{
	color: #000000;
	max-width: 1000px;
	font-size: clamp(14px, 1.4vw, 16px);
	line-height: 1.5;
}

/* Breakpoint para tablets e telas médias */
@media all and (max-width: 60em) {
	.black-buttons {
		flex-wrap: wrap;
	}
}

/* Breakpoint para celulares menores */
@media all and (max-width: 36em) {
	.banner-card {
		bottom: -24px;
		left: 50%;
		transform: translateX(-50%);
		width: max-content;
		max-width: 90%;
		text-align: center;
	}
	
	.black-buttons {
		flex-direction: column;
		align-items: center;
	}

	.black-buttons button {
		width: 100%;
		max-width: 300px;
	}

	.img-card {
		right: 5%;
		left: 5%;
		width: auto;
		top: 50%;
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
			<div class="principal-img">
				<img src="${pageContext.request.contextPath}/img/foto19.jpg" alt="foto do evento">
				<div class="banner-card">
					<h1>Visite</h1>
				</div>
			</div>
			
			<div class="principal-text">
				<div class="tags">
					<p>Conheça mais de perto o que torna a formação na Sul Americana algo especial. Explore o campus. Tenha uma prévia da vida estudantil. Acreditamos que você estará pronto para integrar, de vez, a nossa família.</p>
					<p>Dizem que ver é crer e, como estudantes, não poderíamos concordar mais. Nossa comunidade no campus é um lugar especial, que permanece em seu coração muito tempo depois de você se formar e seguir para o mundo lá fora.
					<br><br>
					Desde caminhar pelos antigos caminhos de tijolos do histórico Horseshoe até observar como a sustentabilidade se integra ao dia a dia, a Sul Americana é um lugar para ser vivenciado. Planeje uma visita e comece seu futuro aqui.</p>
				</div>	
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
			
			<div class="image-banner">
				<img src="${pageContext.request.contextPath}/img/foto2.jpg" alt="foto do evento">
				<div class="img-card">
					<h3>Eu escolhi a UAS porque quando eu pisei no campus, eu instantaneamente me senti em casa!</h3>
					<p>Roberto Cassilhos</p>
				</div>
			</div>
			
			<div class="final-help">
				<div>
					<h1>Nossas Unidades</h1>
					<p>Presente em pontos estratégicos do país, a UAS leva excelência acadêmica e inovação para mais perto de você. Conheça nossos campi nos estados de São Paulo, Acre e Bahia e encontre a unidade ideal para dar o próximo passo na sua formação.</p>
					<div class="black-buttons">
						<button><a href="">DICAS DE TOUR »</a></button>
						<button><a href="">SERVIÇOS DE ACESSIBILIDADE »</a></button>
					</div>
				</div>
			</div>
			
		
		
    </main>
    
    
    <section>
    	<div>
    	</div>
    </section>
    
    <tags:footer />
</div>
</body>
</html>