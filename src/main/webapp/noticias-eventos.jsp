<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Universidade Sul Americana - Notícias e Eventos</title>
<style>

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
	grid-template-columns: 2.5fr 5fr 2fr; 
	grid-template-rows: auto;
}

.principal-img 
{
	display: flex;
	grid-row: 1;
	grid-column: 1 / -1;
}

.principal-img h1
{
	color: #780626;
	grid-column: 1 / -1;
	grid-row: 1;
	padding-left: clamp(16px, 3vw, 40px);
	padding-right: clamp(16px, 3vw, 40px);
	font-size: clamp(2rem, 5vw, 4rem);
	font-family: "Oswald", sans-serif;
	font-weight: 1000;
	text-transform: uppercase;
}

.coluna-auxiliar
{
	grid-column: 1 / 2;
	color: #780626;
	padding-left: clamp(16px, 3vw, 40px);
}

.coluna-auxiliar h2
{
	font-size: clamp(1.25rem, 2vw, 1.5rem);
}

.coluna-auxiliar h3
{
	font-size: clamp(0.95rem, 1.3vw, 1.15rem);
}

.block 
{
	border-bottom: 1px solid #9B9B9B;
}

.center-container
{
	padding-left: clamp(16px, 3vw, 40px);
	padding-right: 16px;
	padding-bottom: clamp(40px, 6vw, 80px);
	padding-top: 24px;
}

.center-container > img
{
	width: 100%;
	height: auto;
	display: block;
}

.block-center 
{
	color: #780626;
	border-bottom: 1px solid #9B9B9B;
	display: grid;
	grid-template-columns: 8fr 2fr;
	grid-template-rows: auto;
	gap: 0 16px;
	padding-bottom: 20px;
	padding-top: 0px;
	margin-top: 0px;
}

.block-center h3
{
	font-size: clamp(1.1rem, 1.7vw, 1.25rem);
}

.block-center p
{
	color: #000000;
	font-size: clamp(0.92rem, 1.3vw, 1rem);
	max-width: 400px;
}

.block-center p,
.block-center h2,
.block-center h3
{
	grid-column: 1 / 2;
}

.block-center .block-img 
{
	grid-column: 2 / 3; 
	grid-row: 1 / 3;
	width: 100%;
	height: auto;
	align-self: start;
}

.block-center .block-img img {
	width: 100%;
	height: auto;
	padding-top: 10px;
	display: block;
}

.center-container > .block-center:first-of-type
{
	display: flex;
	flex-direction: column;
}

.center-container > .block-center:first-of-type p
{
	max-width: 900px;
}

.right-container h4
{
	font-size: clamp(14px, 1.3vw, 16px);
	padding-top: 6px;
	color: #5c5c5c;
	padding-bottom: 6px;
	margin-bottom: 0;
	padding-left: 24px;
}

.spotlight-block
{
	padding: 0px clamp(16px, 2.5vw, 36px) 16px 24px;
}

.spotlight-block img
{
	width: 100%;
	height: auto;
	display: block;
	margin-bottom: 10px;
}

.spotlight-block h4
{
	color: #780626;
	padding: 0;
	margin: 0;
	font-size: clamp(18px, 1.8vw, 22px);
}

.spotlight-block p
{
	color: #000000;
	font-size: clamp(14px, 1.3vw, 16px);
}

/* Breakpoint para tablets e telas médias */
@media all and (max-width: 64em) {
	.principal {
		grid-template-columns: 6fr 4fr;
	}

	.coluna-auxiliar {
		grid-column: 1 / -1;
		grid-row: 3;
		padding-right: clamp(16px, 3vw, 40px);
		margin-bottom: 40px;
	}

	.center-container {
		grid-column: 1 / 2;
		grid-row: 2;
		padding-bottom: 32px;
	}

	.right-container {
		grid-column: 2 / 3;
		grid-row: 2;
	}
}

/* Breakpoint para celulares menores */
@media all and (max-width: 36em) {
	.principal {
		grid-template-columns: 1fr;
	}

	.center-container,
	.right-container,
	.coluna-auxiliar {
		grid-column: 1;
		grid-row: auto;
	}

	.center-container {
		padding-left: 16px;
		padding-right: 16px;
	}

	.right-container h4 {
		padding-left: 16px;
	}

	.spotlight-block {
		padding: 0 16px 16px 16px;
	}

	.coluna-auxiliar {
		padding-left: 16px;
		padding-right: 16px;
	}

	.block-center {
		grid-template-columns: 1fr;
	}

	.block-center .block-img {
		grid-column: 1;
		grid-row: auto;
	}
	
	.principal-img 
	{
		justify-items: center;
		justify-self: center;
		margin-top: 20px;
	}
	
	.coluna-auxiliar
	{
		justify-content: center;
		justify-self: center;
	}
	
	.coluna-auxiliar h2 
	{
		justify-self: center;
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
			<h1>Notícias e Novidades</h1>
		</div>
		
		<div class="coluna-auxiliar">
			<h2>University Events</h2>
			<div class="block one">
				<h3>Semana de Tecnologia e Inovação — Monday, Mar. 18, 2027</h3>
			</div>
			
			<div class="block two">
				<h3>Feira de Profissões da Universidade — Wednesday, Apr. 5, 2027</h3>
			</div>
			
			<div class="block tree">
				<h3>Encontro de Pesquisa e Extensão — Monday, Apr. 12, 2027 </h3>
			</div>
			
			<div class="block four">
				<h3>Festival Cultural Universitário — Saturday, Apr. 24, 2027 </h3>
			</div>
			
			<div class="block five">
				<h3>Mostra de Cinema e Audiovisual — Saturday, May. 8, 2027</h3>
			</div>
		</div>
		
		<div class="center-container">
			<img src="${pageContext.request.contextPath}/img/foto-mulher-qualuquer.jpg" alt="mulher_qualquer">
			
			<div class="block-center one">
				<h3>UAS lamenta a morte de Henrie Monteith Treadwell, sua primeira graduada negra e pioneira na luta pelos direitos civis »</h3>
				<p>Henrie Monteith Treadwell, uma defensora da saúde pública cuja matrícula, há mais de 60 anos, marcou o processo de integração racial da Universidade da Carolina do Sul, faleceu na terça-feira, 27 de outubro.</p>
			</div>
			
			<div class="block-center two">
				<h3>Vencedores de hoquei do ano »</h3>
				<p>Os atletas que mais se destacaram na temporada foram homenageados durante a cerimônia anual da universidade, celebrando o desempenho, a dedicação e as conquistas da equipe de hóquei ao longo do ano.</p>
				<div class="block-img">
					<img src="${pageContext.request.contextPath}/img/foto-hoquei.jpg" alt="foto hoquei">
				</div>
			</div>
		</div>
		
		<div class="right-container">
			<h4>DESTAQUES</h4>
			
			<div class="spotlight-block one">
				<img src="${pageContext.request.contextPath}/img/fotoaluna.jpg" alt="foto mulher">
				<h4>Estudante de ciências marinhas da UAS combina conservação da vida selvagem com narrativa visual e divulgação »</h4>
				<p>Alden Zerkle transformou o seu amor de infância pelo oceano num caminho rumo à carreira dos seus sonhos como documentarista da vida selvagem.</p>
			</div>	
			
			<div class="spotlight-block one">
				<img src="${pageContext.request.contextPath}/img/fotocara.jpg" alt="foto mulher">
				<h4>Quatro gerações de uma família de Hartsville deixam a sua marca na Americana</h4>
				<p>Quatro gerações da família Scaffer, de Xique-Xique, frequentaram a Universidade da Sul Americana. O mais recente, Colin Scaffer, é um dos homenageados de 2026 do gamersday, um grupo de antigos alunos de destaque com menos de 35 anos escolhido pelo CSA.</p>
			</div>	
		
		</div>
    </main>
    

    
    <tags:footer />
</div>
</body>
</html>