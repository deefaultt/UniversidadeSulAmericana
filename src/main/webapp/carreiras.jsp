<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<!doctype html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="x-ua-compatible" content="ie=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Universidade Sul Americana - Carreiras</title>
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
	padding-left: clamp(20px, 4vw, 40px);
	padding-right: clamp(20px, 4vw, 40px);
	display: grid; 
	grid-template-columns: 8fr 2fr;
	align-items: center;
	gap: 24px;
	padding-top: 20px;
	padding-bottom: clamp(36px, 5vw, 60px);
}

.enps-text h2 
{
	max-width: 700px;
	font-family: "Libre Baskerville", serif;
	letter-spacing: -1px;
	color: #780626;
	font-size: clamp(1.35rem, 2.5vw, 2rem);
	font-weight: 400;
	text-transform: capitalize;
}

.enps img 
{
	height: clamp(160px, 25vw, 300px);
	width: auto;
	padding-top: clamp(10px, 2.5vw, 30px);
}

.enps-text p
{
	color: #000000;
	max-width: 800px;
	line-height: 1.5;
	font-size: clamp(14px, 1.4vw, 16px);
}

.benefits 
{
	grid-row: 5;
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
	font-family: "Oswald", sans-serif;
	font-weight: 700;
	letter-spacing: -1px;
	text-transform: uppercase;
	max-width: 800px;
}

.benefits p
{
	color: #000000;
	max-width: 750px;
	font-size: clamp(14px, 1.4vw, 16px);
	padding: 0;
	margin: 0;
}

.enps button
{
	width: clamp(150px, 20vw, 170px);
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

.block-img 
{
	height: clamp(95px, 14vw, 150px);
	width: auto;
}

.block-img img 
{
	width: 100%;
	height: 100%;
	object-fit: contain;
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

.final-help
{
	grid-row: 6;
	grid-column: 1 / 3;
	display: flex;
	text-align: center;
	justify-items: center;
	justify-content: center;
	padding: 0 20px;
	padding-bottom: 48px;
	background-color: #ededed;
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
	.enps {
		grid-template-columns: 1fr;
		justify-items: start;
	}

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

	.grid-benefits {
		flex-direction: column;
		align-items: center;
	}

	.benefits .block {
		max-width: 100%;
	}
	
	.enps img 
	{
		display: none;
	}
	
	.enps,
	.enps-text
	{
		justify-content: center;
		justify-self: center;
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
			<img src="${pageContext.request.contextPath}/img/foto6.jpg" alt="foto do evento">
			<div class="banner-card">
				<h1>Carreiras</h1>
			</div>
		</div>
		<div class="principal-text">
			<div class="tags">
				<p>Atuar na UAS oferece oportunidades de carreira em um ambiente acadêmico e tecnológico de ponta. As vagas abrangem desde cargos administrativos e de suporte técnico até posições de docência e pesquisa.</p>
				<p>Os funcionários da universidade fazem parte de um dos ambientes de trabalho mais dinâmicos e prósperos do estado. A universidade investe em benefícios competitivos, desenvolvimento pessoal e profissional e na criação de um ambiente acadêmico que valoriza a inclusão.</p>
			</div>	
		</div>
		
		<div class="enps">
			<div class="enps-text">
				 <h2>Sede da universidade considerada o melhor local de trabalho pela revista Forbes</h2>
				 <p>Se você deseja fazer parte do melhor ambiente de trabalho universitário do estado, comece sua busca hoje mesmo. Atráves do Linkedin, podes explorar as vagas disponíveis ou criar alertas de emprego com base em seus interesses para ser notificado sobre oportunidades futuras.</p>
				 <button type="button"><a href="https://www.linkedin.com/" target="_blank">PROCURAR VAGAS </a></button>
			</div>
			<img src="${pageContext.request.contextPath}/img/enraizar-scaled.webp" alt="selo forbas">
		</div>
		
		
		<div class="benefits">
			<h1>Benefícios e opções abrangentes para servidores</h1>
			<p>Existem muitos motivos pelos quais você escolhe trabalhar para — ou permanecer em — uma empresa. Na Sul Americana, oferecemos um pacote completo de benefícios e opções que, em conjunto, melhoram a vida de nossos funcionários.</p>
			<div class="grid-benefits">
				<div class="block one">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/saude.svg" alt="selo forbas">
					</div>		
					<h3>Plano de Saúde »</h3>
					<p>Monte o pacote de coberturas que se adapta à sua vida, incluindo seguro médico, oftalmológico, odontológico, de vida, contra câncer, para internação hospitalar, automotivo e residencial.</p>
				</div>
				<div class="block two">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/porquinho.svg" alt="selo forbas">
					</div>		
					<h3>Planos de Aposentadoria »</h3>
					<p>Os funcionários elegíveis podem optar por ingressar no programa de previdência tradicional do Sistema de Aposentadoria Sul America ou no programa de aposentadoria estadual facultativo.</p>
				</div>
				<div class="block three">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/maleta.svg" alt="selo forbas">
					</div>		
					<h3>Folgas e Feriados »</h3>
					<p>Além de feriados remunerados, a maioria dos funcionários acumula licenças médicas e férias anuais; outros podem ter acesso a licenças remuneradas ou a um período de afastamento para fins de licença sabática.</p>
				</div>
				<div class="block four">
					<div class="block-img">
						<img src="${pageContext.request.contextPath}/img/celular.png" alt="selo forbas">
					</div>		
					<h3>Estimador de Remuneração »</h3>
					<p>De folgas remuneradas a seguro de vida, calcule o valor total do conjunto de benefícios oferecidos aos colaboradores em tempo integral na UAS.</p>
				</div>
			</div>
		</div>
		
		<div class="final-help">
			<div>
				<h1>Nós estamos aqui para ajudar!</h1>
				<p> A Universidade Sul Americana (UAS) tem o compromisso de oferecer igualdade de oportunidades de emprego a todos os candidatos durante o processo seletivo. Caso tenha dúvidas gerais ou precise de recursos de acessibilidade e adaptações razoáveis durante a inscrição on-line, entre em contato com o nosso Departamento de Atração de Talentos pelo telefone (41) 3340-8520 ou pelo e-mail carreiras@uas.edu.br. Candidatos com deficiência auditiva ou de fala podem utilizar a Central de Intermediação em Libras (CIL) ou o serviço de atendimento acessível pelo telefone 0800-725-4490 e solicitar a transferência para o ramal 8520.</p>
			</div>
		</div>
    </main>
    
   
    
    <tags:footer />
</div>
</body>
</html>