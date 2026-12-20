<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Estudante | Universidade Sul Americana</title>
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
	font-size: clamp(1.75rem, 4.8vw, 4rem);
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
	
.enps
{
	grid-row: 3;
	grid-column: 1 / 3;
	background-color: #780626;
	padding-left: clamp(20px, 4vw, 40px);
	display: grid; 
	grid-template-columns: 5fr 5fr;
	gap: 20px;
}

.enps-text
{
	padding-right: 20px;
}

.enps-text h2 
{
	max-width: 700px;
	font-family: "Oswald", sans-serif;
	color: #ffffff;
	font-size: clamp(1.6rem, 3vw, 2.5rem);
	font-weight: 400;
	margin-bottom: 0;
	padding-bottom: 0;
}

.enps img 
{
	width: 100%;
	height: 100%;
	max-height: 480px;
	object-fit: cover;
	display: block;
	margin: 0;
	padding: 0;
}

.enps-text p
{
	color: #ffffff;
	max-width: 600px;
	line-height: 1.5;
	font-size: clamp(14px, 1.4vw, 16px);
}

.enps button
{
	width: min(290px, 100%);
	background-color: #000000;
	border: 2px solid #ffffff;
	box-shadow: none;
	padding: clamp(14px, 1.8vw, 20px) 10px;
	margin-top: 20px;
	margin-bottom: clamp(28px, 5vw, 60px);
}

.enps button a 
{
	color: white;
	font-size: clamp(16px, 1.6vw, 20px);
	font-weight: 700;
	font-family: "Oswald", sans-serif;
	text-decoration: none;
	text-transform: uppercase;
}
	
.benefits 
{
	grid-row: 4;
	grid-column: 1 / -1; 
	display: flex; 
	width: 100%;
	box-sizing: border-box;
	flex-direction: column;
	align-items: center;
	text-align: center;
	padding: clamp(28px, 4vw, 40px) 20px;
	margin-bottom: clamp(32px, 5vw, 60px);
}

.benefits h1 
{
	font-family: "Libre Baskerville", serif;
	font-weight: 700;
	letter-spacing: -1px;
	max-width: 800px;
}

.benefits p
{
	color: #000000;
	max-width: 900px;
	font-size: clamp(14px, 1.4vw, 16px);
	padding: 0;
	margin: 0;
}

.block p,
.block h3
{
	text-align: left;
}

.block-img 
{
	height: clamp(180px, 22vw, 250px);
	width: auto;
}

.block-img img 
{
	width: 100%;
	height: 100%;
	object-fit: cover;
	display: block;
}

.benefits h3 
{
	color: #780626;
	font-size: clamp(18px, 1.8vw, 22px);
}

.benefits .block
{
	max-width: 250px;
}

.grid-benefits 
{
	padding-top: clamp(32px, 5vw, 60px);
	display: flex;
	flex-direction: row;
	justify-content: center;
	gap: clamp(24px, 3.5vw, 40px);
}

.enps-two
{
	grid-row: 5;
	grid-column: 1 / 3;
	background-color: #ededed;
	display: grid; 
	grid-template-columns: 5fr 5fr;
	gap: 20px;
	padding: 0px 0px 0px clamp(20px, 4vw, 40px);
	margin: clamp(24px, 4vw, 40px) 0;
}

.enps-two .enps-text h2 
{
	max-width: 700px;
	font-family: "Oswald", sans-serif;
	letter-spacing: -1px;
	color: #780626;
	font-size: clamp(1.6rem, 3vw, 2.5rem);
	font-weight: 700;
	text-transform: capitalize;
}

.enps-two img 
{
	height: 100%;
	max-height: 440px;
	width: 100%;
	object-fit: cover;
	justify-self: center;
}

.enps-two .enps-text p
{
	color: #000000;
	max-width: 600px;
	line-height: 1.5;
	font-size: clamp(14px, 1.4vw, 16px);
}

.enps-two button
{
	width: min(290px, 100%);
	background-color: #780626;
	border: 2px solid #000000;
	box-shadow: none;
	padding: clamp(14px, 1.8vw, 20px) 10px;
	margin-top: 20px;
	margin-bottom: clamp(24px, 4vw, 40px);
}

.enps-two button a 
{
	color: white;
	font-size: clamp(16px, 1.6vw, 19px);
	font-weight: 700;
	font-family: "Oswald", sans-serif;
	text-decoration: none;
}

.final-help
{
	grid-row: 6;
	grid-column: 1 / 3;
	display: flex;
	text-align: center;
	justify-items: center;
	justify-content: center;
	padding: 0 20px;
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
	.grid-benefits {
		flex-wrap: wrap;
	}

	.benefits .block {
		max-width: 280px;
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

	.principal-text {
		text-align: center;
	}

	.enps,
	.enps-two {
		grid-template-columns: 1fr;
		padding-left: 0;
		text-align: center;
	}

	.enps .enps-text,
	.enps-two .enps-text {
		padding: 16px 20px 0 20px;
		display: flex;
		flex-direction: column;
		align-items: center;
	}

	.grid-benefits {
		flex-direction: column;
		align-items: center;
	}

	.benefits .block {
		max-width: 100%;
		text-align: center;
	}

	.block p,
	.block h3 {
		text-align: center;
	}
	
	.enps img,
	.enps-two img {
		display: none;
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
			<img src="${pageContext.request.contextPath}/img/foto17.jpg" alt="foto do evento">
			<div class="banner-card">
				<h1>Estude na Sul Americana</h1>
			</div>
		</div>
		<div class="principal-text">
			<div class="tags">
				<p>Mais de 200 anos de história encontram uma formação acadêmica de vanguarda na Universidade Sul Americana. O que você aprenderá em sala de aula é apenas o começo da sua experiência universitária.</p>
				<p>Escolha entre centenas de opções de cursos em uma das principais universidades do país. Fora da sala de aula, desfrute de um dos campi universitários mais acolhedores e voltados para o estudante. Oferecemos a melhor experiência de primeiro ano entre as universidades públicas do país. Somos uma instituição de referência, reconhecida pela classificação Carnegie em pesquisa e engajamento comunitário. Um ambiente inclusivo. Aqui, você encontra o mundo.
				<br> <br>
				Os estudantes têm acesso a um universo de programas acadêmicos e oportunidades de aprendizado que ampliam o conhecimento, ao mesmo tempo em que promovem o desenvolvimento profissional e pessoal. A cada semestre, refine seus objetivos, explore novos caminhos e aproxime-se de suas ambições acadêmicas. Somente aqui, você terá acesso a alguns dos melhores acadêmicos do país — e do mundo.</p>
			</div>	
		</div>
		
		<div class="enps">
			<div class="enps-text">
				 <h2>Persiga o Conhecimento</h2>
				 <p>Junte-se a uma comunidade engajada de acadêmicos na Sul Americana. Nossa instituição de pesquisa de alto nível é uma porta de entrada para mais de 230 programas de pós-graduação, distribuídos por 16 faculdades e escolas. Nossos mais de 6.500 estudantes de pós-graduação têm a oportunidade de realizar pesquisas ao lado de docentes de renome mundial — profissionais que lideram o estado em produtividade de pesquisa, segundo o The National Research Council.</p>
				 <button type="button"><a href="https://www.linkedin.com/" target="_blank">Encontre seu caminho » </a></button>
			</div>
			<img src="${pageContext.request.contextPath}/img/foto14.jpg" alt="imagem meninas">
		</div>
		
		<div class="benefits">
			<h1>Profissionais adequados</h1>
			<p>Nossos programas profissionais são a primeira escolha para muitos dos futuros médicos, advogados e farmacêuticos do nosso estado. Um dos motivos é a acessibilidade a um corpo docente de alto nível, com uma excelente relação custo-benefício — conforme reconhecido pela U.S. News e pela Forbes.</p>
			<div class="grid-benefits">
				<div class="block one">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/prof1.jpg" alt="selo forbas">
					</div>		
					<h3>Joseph F. Rice Direito »</h3>
					<p>A Faculdade de Direito Joseph F. Rice, uma das mais antigas do país, forma advogados, juízes, legisladores e governadores desde 1867. Nossos ex-alunos utilizam seus diplomas de direito para buscar a justiça, lutar pelos oprimidos e tornar o mundo um lugar melhor.</p>
				</div>
				<div class="block two">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/prof2.jpg" alt="selo forbas">
					</div>		
					<h3>Curso de Medicina Acre »</h3>
					<p>Somos líderes no ensino de atenção primária, pioneiros em pesquisa e prestadores de atendimento humanizado ao paciente há mais de 30 anos. Nossos alunos vivenciam ambientes reais de assistência médica desde o início para apoiar seu crescimento focados no paciente.</p>
				</div>
				<div class="block three">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/prof3.jpg" alt="selo forbas">
					</div>		
					<h3>Curso de Medicina Bahia »</h3>
					<p>Atendendo à região norte e arredores, somos uma das duas únicas faculdades de medicina do Brasil que treinam alunos como paramédicos (técnicos de emergência médica) nas primeiras seis semanas de sua formação médica. </p>
				</div>
				<div class="block four">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/prof4.jpg" alt="selo forbas">
					</div>		
					<h3>Faculdade de Farmácia »</h3>
					<p>Há mais de 150 anos, a Faculdade de Farmácia prepara estudantes para ingressar no mundo da prática profissional, da pesquisa, da indústria farmacêutica e muito mais. Os alunos do nosso programa credenciado preparam-se para carreiras na linha de frente da área da saúde.</p>
				</div>
			</div>
		</div>
		
		<div class="enps-two">
			<div class="enps-text">
				 <h2>Auxilios e Benefícios</h2>
				 <p>Na Universidade Sul Americana, acreditamos que o talento deve ser o único critério para o sucesso acadêmico. Por isso, oferecemos um amplo programa de bolsas de mérito, auxílios financeiros, isenções de taxas e oportunidades de monitoria e iniciação científica remuneradas para apoiar sua jornada do início à formatura.</p>
				 <button type="button"><a href="https://www.linkedin.com/" target="_blank">INSCREVA-SE NO EDITAL » </a></button>
			</div>
			<img src="${pageContext.request.contextPath}/img/auxilio.jpg" alt="selo forbas">
		</div>
		
		<div class="final-help">
			<div>
				<h1>É Estudante?</h1>
				<p>Já faz parte da nossa comunidade acadêmica? Acompanhe suas notas, horários, calendário e serviços estudantis na palma da mão baixando o aplicativo oficial da UAS na Google Play ou na App Store. </p>
			</div>
		</div>
		
    </main>
    
   
    
    <tags:footer />
</div>
</body>
</html>