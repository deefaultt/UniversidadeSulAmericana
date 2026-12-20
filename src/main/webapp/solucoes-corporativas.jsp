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
	display: flex;
	flex-direction: column;
	justify-content: center;
	margin: 0;
	padding: 0px 0px 84px 0px;
	box-sizing: border-box;
	width: 100%;
}
	
.principal .img-card
{
	width: 100%;
	height: 395px;
	margin-bottom: 60px;
	grid-column: 1 / -1;
	position: relative;
	overflow: visible;
}

.banner-card 
{
	position: absolute;
	bottom: -45px; 
	left: 12%; 
	background-color: #780626; 
	padding: 0px 12px;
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

.img-card img 
{
	width: 100%;
	height: 100%;
	object-fit: cover;
	object-position: center 35%;
	display: block;
}

.inside-principal
{
	display: grid; 
	grid-template-columns: 7.5fr 2.5fr;
	grid-template-rows: auto;
	padding: 0 clamp(20px, 5vw, 60px);      
}

.title
{
	margin-right: clamp(0px, 3vw, 32px);
}

.title p 
{
	color: #000000;
	font-size: clamp(16px, 1.8vw, 20px);
	text-align: justify;
}

.info-office 
{
	background-color: #ededed;
	margin-top: clamp(24px, 6vw, 80px);
	border-top: 4px solid #780626;
	padding-left: 12px;
	padding-right: 12px;
	padding-bottom: 22px;
	align-self: start;
}

.info-office p,
.info-office h3
{
	color: #000000;
	margin: 0;
	padding: 0;
}

.info-office h3
{
	font-size: clamp(14px, 1.4vw, 16px);
}

.info-office p
{
	margin-bottom: 12px;
	font-size: clamp(13px, 1.2vw, 14px);
}

.info-office h2
{
	color: #780626;
	font-size: clamp(1.2rem, 1.8vw, 1.5rem);
	margin: 0;
	padding: 0;
	padding-top: 6px;
	padding-bottom: 8px;
}

.card-img
{
	height: clamp(85px, 12vw, 120px);
	width: clamp(85px, 12vw, 120px);
	overflow: hidden;
}

.card-img img 
{
	width: 100%;
	height: 100%;
	object-fit: cover;
	object-position: center 35%;
	display: block;
}

.card
{
	padding-top: 8px;
	display: grid; 
	grid-template-columns: auto 8fr; 
	grid-template-rows: auto;
	align-content: center;
	justify-content: center;
	padding-bottom: 8px;
}

.card h4
{
	color: #780626;
	font-size: clamp(16px, 1.6vw, 18px);
	margin: 0;
	padding: 0;
}

.text-card
{
	padding-left: 16px;
}

.text-card p 
{
	font-size: clamp(14px, 1.4vw, 16px);
	color: #212121;
}

.title h1
{
	color: #780626;
	font-size: clamp(1.5rem, 3vw, 2rem);
}

/* Breakpoint para tablets e telas médias */
@media all and (max-width: 60em) {
	.inside-principal {
		grid-template-columns: 1fr;
		gap: 24px;
	}

	.title {
		margin-right: 0;
	}

	.info-office {
		margin-top: 16px;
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
	
	.principal .img-card {
		height: 268px;
	}
	
	
	.img-card img 
	{
		height: 268px;
		transform: none;
	}
	
	

	.principal-text {
		text-align: center;
	}

	.inside-principal {
		padding: 0 16px;
	}

	.card {
		grid-template-columns: 1fr;
		gap: 12px;
	}

	.card-img {
		width: 100%;
		height: clamp(160px, 45vw, 220px);
	}

	.text-card {
		padding-left: 0;
	}
	
	.card .card-img 
	{
		display: none;
	}
	
}

</style>

<style>
@import url('https://fonts.googleapis.com/css2?family=Oswald:wght@200..700&display=swap');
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
	    <div class="img-card">
			<img src="${pageContext.request.contextPath}/img/foto8.jpg" alt="foto do evento">
			<div class="banner-card">
				<h1>Corporativo</h1>
			</div>
		</div>
	    <div class="inside-principal">
	    	<div class="title">
			    <h1>Oportunidades de parceria comercial</h1>
			    <p>O Escritório de Engajamento Econômico conecta empresas, o setor industrial e empreendedores aos diversos recursos da Universidade Sul Americana, visando criar empregos, acelerar a inovação e impulsionar a prosperidade econômica no estado, na região e ao redor do mundo.</p>
			    
			   	<div class="cards">
			   		<hr>
			   		<div class="card one">
				   		<div class="card-img">
				   			<img src="${pageContext.request.contextPath}/img/little-photo1.jpg" alt="foto do evento">
				   		</div>
				   		<div class="text-card">
				   			<h4>Soluções para negócios</h4>
				   			<p>Somos o seu ponto único de contato para ajudar a conectar sua empresa aos recursos da única instituição de pesquisa de alto nível (classificação Carnegie) da Carolina do Sul. Oferecemos acesso a talentos, pesquisas, equipamentos e instalações para auxiliar no crescimento do seu negócio.</p>
			   			</div>
			   		</div>
			   		
			   		<hr>
			   		
			   		<div class="card two">
				   		<div class="card-img">
				   			<img src="${pageContext.request.contextPath}/img/little-photo3.jpg" alt="foto do evento">
				   		</div>
				   		<div class="text-card">
				   			<h4>Empreendedorismo</h4>
				   			<p>We coordinate the entrepreneurial programs offered by our centers and institutes and nurture your new venture through CETi, the USC Startup Center. Our business launching pad provides a range of services to students, faculty, alumni and community members focused on creating and accelerating successful enterprises.</p>
			   			</div>
			   		</div>
			   		
			   		<hr>
			   		
			   		<div class="card three">
				   		<div class="card-img">
				   			<img src="${pageContext.request.contextPath}/img/little-photo4.jpg" alt="foto do evento">
				   		</div>
				   		<div class="text-card">
				   			<h4>Distrito de Pesquisa Inovista</h4>
				   			<p>Nosso Distrito de Pesquisa Innovista oferece espaços de escritório e laboratório para sua empresa ou startup voltada à inovação. Com uma extensão de 500 acres (aproximadamente 200 hectares), o distrito está localizado no coração da capital da Carolina do Sul, reunindo elementos governamentais, educacionais e culturais do estado em um único local vibrante.</p>
			   			</div>
			   		</div>
			   		
			   		<hr>
			   		
			   		<div class="card four">
				   		<div class="card-img">
				   			<img src="${pageContext.request.contextPath}/img/little-photo2.jpg" alt="foto do evento">
				   		</div>
				   		<div class="text-card">
				   			<h4>Comercialização de Tecnologia</h4>
				   			<p>Nossos renomados pesquisadores estão desenvolvendo inovações que mudarão o mundo, e queremos ver esses avanços no mercado. Nossos especialistas em patentes e licenciamento tornam simples e rentável para você licenciar nossas tecnologias e estabelecer parcerias de pesquisa.</p>
			   			</div>
			   		</div>
			   		

			   	</div>
		    </div>
		    
		    <div class="info-office">
		    	<h2>Gabinete de Recursos</h2>
		    	<h3>Diretor Executivo</h3>
		    	<p>Doctor Bill</p>
		    	<h3>Website:</h3>
		    	<p>billwiththepill.com</p>
		    	<h3>Endereço:</h3>
		    	<p>R. Dr. Gregorio Costa, 237 <br> - Pindamonhangaba</p>
		    	<h3>Telefone:</h3>
		    	<p>4002-8922</p>
		    </div>
	    </div>
    </main>
    
    
    <tags:footer />
</div>
</body>
</html>