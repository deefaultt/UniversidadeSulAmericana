<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Sobre | Universidade Sul Americana</title>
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
	grid-template-rows: auto auto auto auto auto auto;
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
	grid-row: 2;	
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
	object-position: center;
	display: block;
	margin: 0;
	padding: 0;
}

.principal-text 
{
	grid-row: 3;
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

.enps
{
	grid-row: 4;
	grid-column: 1 / 3;
	background-color: #ededed;
	display: grid; 
	grid-template-columns: 8fr 2fr;
	gap: 24px;
	padding: clamp(28px, 4vw, 40px) 8%;
	margin: clamp(24px, 4vw, 40px) 0;
}

.enps-text h2 
{
	max-width: 700px;
	font-family: "Libre Baskerville", serif;
	letter-spacing: -1px;
	color: #780626;
	font-size: clamp(1.35rem, 2.5vw, 2rem);
	font-weight: 700;
	text-transform: capitalize;
}

.enps img 
{
	height: clamp(260px, 32vw, 400px);
	width: clamp(200px, 24vw, 280px);
	object-fit: cover;
	margin-top: -65px;
	margin-bottom: -65px;
	justify-self: center;
}

.enps-text p
{
	color: #000000;
	max-width: 800px;
	line-height: 1.5;
	font-size: clamp(14px, 1.4vw, 16px);
}

.enps button
{
	width: min(300px, 100%);
	background-color: #780626;
	border: none;
	box-shadow: none;
	padding: clamp(14px, 1.8vw, 20px) 10px;
	margin-top: 20px;
}

.enps button a 
{
	color: white;
	font-size: clamp(16px, 1.6vw, 19px);
	font-weight: 700;
	font-family: "Oswald", sans-serif;
	text-decoration: none;
}

.security-campus
{
	grid-row: 5;
	grid-column: 1 / -1;
	display: flex;
	align-items: center;
	padding: clamp(40px, 6vw, 80px) 20px clamp(56px, 8vw, 120px) 20px;
	flex-direction: column;
	text-align: center;
}

.security-campus h1 
{
	font-family: "Libre Baskerville", sans-serif;
	font-weight: 700;
}

.security-campus p
{
	color: #000000;           
	max-width: 900px;
	font-size: clamp(15px, 1.6vw, 18px);
	line-height: 1.5;
}

.tesouraria
{
	grid-row: 6;
	grid-column: 1 / -1;
	align-items: center;
	display: flex;
	flex-direction: column;
	background-color: #ededed;
	padding: 0 20px;
}

.tesouraria h1 
{
	font-family: "Oswald", sans-serif;
	font-weight: 700;
	text-transform: uppercase;
	padding-top: 20px;
	font-size: clamp(2rem, 5vw, 4rem);
	padding-bottom: 0;
	margin-bottom: 0;
}

.tesouraria p
{
	color: #000000;
	max-width: 900px;
	line-height: 1.5;
	font-size: clamp(14px, 1.4vw, 16px);
	text-align: center;
	padding-bottom: clamp(40px, 6vw, 80px);
}

/* Breakpoint para tablets e telas médias */
@media all and (max-width: 60em) {
	.enps {
		grid-template-columns: 1fr;
		padding: 32px 6%;
		margin: 20px 0;
	}

	.enps img {
		margin-top: 12px;
		margin-bottom: 0;
		width: min(280px, 100%);
		height: clamp(260px, 50vw, 360px);
	}
}

/* Breakpoint para celulares menores (tudo centralizado) */
@media all and (max-width: 36em) {
	.banner-card {
		bottom: -24px;
		left: 50%;
		transform: translateX(-50%);
		width: max-content;
		max-width: 90%;
		text-align: center;
	}

	.principal-text {
		text-align: center;
	}

	.enps {
		text-align: center;
		padding: 28px 20px;
	}

	.enps-text {
		display: flex;
		flex-direction: column;
		align-items: center;
	}

	.security-campus,
	.tesouraria {
		text-align: center;
	}
	
	.principal-img {
		height: 268px;
	}

	.principal-img img {
		height: 100%;
		transform: none;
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
			<img src="${pageContext.request.contextPath}/img/foto3.jpg" alt="foto do evento">
			<div class="banner-card">
				<h1>Sobre</h1>
			</div>
		</div>
		<div class="principal-text">
			<div class="tags">
				<p>Há muito a aprender sobre a universidade que, há mais de 200 anos, ocupa um lugar central na Carolina do Sul. Conheça melhor nossas conquistas, aspirações e as pessoas que nos tornam bem-sucedidos.</p>
				<p>A Universidade da Carolina do Sul é um cenário repleto de história, onde ambições acadêmicas e profissionais ganham vida todos os dias. Seja em sessões de estudo tranquilas no Horseshoe ou em experiências estudantis vibrantes, nosso campus carrega uma trajetória de 225 anos dedicada a preparar a próxima geração de líderes.
				<br><br>
					Conheça-nos melhor por meio de nossos momentos históricos e marcos importantes, ou descubra como você pode fazer parte de tudo isso integrando nosso corpo docente ou nossa equipe administrativa. Conecte-se com as pessoas que, hoje, estão moldando o nosso futuro.</p>
			</div>	
		</div>
		
		<div class="enps">
			<div class="enps-text">
				 <h2>Liderança Universitária</h2>
				 <p>A universidade é regida por um conselho administrativo cujos membros são nomeados pelo governador e pelos legisladores estaduais. Além disso, a estrutura de liderança inclui dirigentes — aprovados pelo conselho — que são responsáveis ​​pela supervisão de aspectos fundamentais da universidade.</p>
				 <button type="button"><a href="https://www.linkedin.com/" target="_blank">CONHEÇA NOSSA LIDERANÇA</a></button>
			</div>
			<img src="${pageContext.request.contextPath}/img/caraqualquer.jpg" alt="selo forbas">
		</div>
		
		<div class="security-campus">
			<h1>Segurança do Campus</h1>
			<p>A Universidade Sul Americana (UAS) conta com monitoramento por câmeras, controle de acesso nas portarias e patrulhamento 24 horas para garantir a proteção da comunidade acadêmica. O campus também dispõe de iluminação estratégica, postos de apoio e uma central de atendimento rápido para emergências e primeiros socorros.</p>
		</div>
		
		<div class="tesouraria">
			<h1>Tesouraria</h1>
			<p>A Tesouraria da Universidade Sul Americana (UAS) é responsável pela gestão financeira institucional, pelo processamento de mensalidades e taxas acadêmicas, bem como pelo repasse de bolsas e auxílios estudantis. O setor também oferece atendimento para emissão de boletos, negociação de débitos e esclarecimento de dúvidas sobre pagamentos e comprovantes fiscais.</p>
		</div>
		
    </main>
    
   
    
    <tags:footer />
</div>
</body>
</html>