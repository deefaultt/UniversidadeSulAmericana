<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="tags" tagdir="/WEB-INF/tags" %>
<%@ page import="java.util.List, br.com.universidade.model.Conteudo" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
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
	padding: 0 20px;
}	

.container {
	display: grid;
	grid-template-columns: minmax(0, 1fr);
	grid-template-rows: auto auto auto auto auto;
	font-family: "PT Sans", sans-serif;
}

.principal
{
	grid-column: 1 / -1;
	grid-row: 3;
	display: grid;
	grid-template-columns: 6.8fr 2.2fr;
	gap: 24px;
	padding-bottom: clamp(40px, 6vw, 60px);
}

.left-column {
	min-width: 0;
}

.first-words h1
{
	padding-top: 0px;
	padding-left: clamp(16px, 3vw, 28px);
	padding-right: 16px;
	color: #780626;
	font-family: "Oswald", sans-serif;
	font-size: clamp(1.75rem, 3.5vw, 2.5rem);
}

.first-words p 
{
	padding: 0;
	margin: 0;
	font-size: 12px;
	padding-left: clamp(16px, 3vw, 28px);
	padding-top: 26px;
	color: #000000;
}

.first-words p span
{
	color: #780626;
}

.info-office 
{
	border: 1px solid #c7c7c7;
	margin-top: clamp(24px, 10vw, 150px);
	border-left: 4px solid #780626;
	padding-left: 12px;
	padding-right: 12px;
	padding-bottom: 22px;
	align-self: start;
	margin-right: 20px;
}

.info-office p
{
	color: #000000;
	margin: 0;
	padding: 0;
	margin-bottom: 12px;
	font-size: 14px;
}

.info-office h3
{
	color: #780626;
	margin: 0;
	padding: 0;
	padding-top: 22px;
	padding-bottom: 8px;
	font-family: "Libre Baskerville", serif;
}

.other-links a 
{
	color: #780626;
	font-weight: bold;
	text-decoration: underline;
	margin-bottom: 0px;
	font-size: 14px;
	cursor: pointer;
}

.other-links 
{
	display: flex;
	flex-direction: column;
}

.bar {
	display: flex;
	align-items: center;
	width: calc(100% - clamp(32px, 6vw, 72px));
	max-width: 680px;
	height: 44px;
	padding: 0 12px;
	border: 1px solid #b8b8b8;
	background-color: #ffffff;
	box-sizing: border-box;
	font-family: Arial, sans-serif;
	margin-left: clamp(16px, 4.5vw, 52px);
}

.bar input {
	flex: 1;
	min-width: 0;
	height: 30px;
	border: none;
	border-bottom: 1px solid #e0e0e0;
	outline: none;
	font-size: 16px;
	color: #333333;
	background: transparent;
	padding-bottom: 2px;
}

.bar .clear-btn {
	background: none;
	border: none;
	color: #555555;
	font-size: 18px;
	cursor: pointer;
	padding: 0 4px 0 12px;
	display: flex;
	align-items: center;
	justify-content: center;
}

.bar .clear-btn:hover {
	color: #000000;
}

/* Lista de resultados quando há mais de 1 página encontrada */
.resultados-area {
	margin-left: clamp(16px, 4.5vw, 52px);
	margin-right: 16px;
	margin-top: 24px;
	margin-bottom: clamp(24px, 4vw, 40px);
	max-width: 680px;
	font-family: Arial, sans-serif;
}

.resultados-status {
	color: #666666;
	font-size: 13px;
	border-bottom: 1px solid #e0e0e0;
	padding-bottom: 8px;
	margin-bottom: 20px;
}

.resultado-item {
	margin-bottom: 22px;
}

.resultado-item a {
	color: #780626;
	font-size: clamp(16px, 1.8vw, 18px);
	font-weight: bold;
	text-decoration: underline;
}

.resultado-item a:hover {
	color: #4d0318;
}

.resultado-url {
	color: #333333;
	font-size: 13px;
	margin: 3px 0;
	word-break: break-word;
}

.resultado-desc {
	color: #222222;
	font-size: 14px;
	line-height: 1.4;
	margin: 4px 0 0 0;
}

.info-office.two
{
	padding-top: 0px;
	margin-top: 28px;
}

.right-column {
	min-width: 0;
}

/* Faz a imagem respeitar exatamente a largura do bloco */
.img-inside-office {
	margin-left: -12px;
	margin-right: -12px;
}

.img-inside-office img {
	width: 100%;
	height: auto;
	display: block;
}

/* Breakpoint para tablets e telas médias */
@media all and (max-width: 60em) {
	.principal {
		grid-template-columns: 1fr;
	}

	.info-office {
		margin-top: 16px;
		margin-left: clamp(16px, 4.5vw, 52px);
		margin-right: clamp(16px, 4.5vw, 52px);
	}
}

/* Breakpoint para celulares menores */
@media all and (max-width: 36em) {
	.container > * {
		padding: 0;
	}

	.first-words p,
	.first-words h1 {
		padding-left: 16px;
		padding-right: 16px;
	}

	.bar {
		margin-left: 16px;
		margin-right: 16px;
		width: calc(100% - 32px);
	}

	.resultados-area {
		margin-left: 16px;
		margin-right: 16px;
	}

	.info-office {
		margin-left: 16px;
		margin-right: 16px;
	}
	
	.info-office.two
	{
		margin-bottom: 62px;
	}
}

</style>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Arvo:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Oswald:wght@200..700&display=swap');
</style>
</head>
<body>
<div class="container">
	<tags:topbar />

   	<div class="principal">
   	
   	<div class="left-column">
   		<div class="first-words">
   			<p><span>UAS</span> » Procura</p>
   			<h1>PROCURE NA UNIVERSIDADE SUL AMERICANA</h1>
   		</div>
   		
   		<div class="search">
   			<form action="buscar" method="get" class="bar">
			  <input type="text" name="q" id="searchInput" value="${termoBuscado}" placeholder="Pesquisar..." />
			  <button type="button" class="clear-btn" id="clearBtn" aria-label="Limpar busca">&#10005;</button>
			</form>

		<div class="resultados-area">
			<%
				String erroBusca = (String) request.getAttribute("erroBusca");
				String termoBuscado = (String) request.getAttribute("termoBuscado");
				List<Conteudo> resultados = (List<Conteudo>) request.getAttribute("resultados");
		
				if (erroBusca != null) {
			%>
				<p style="color: #780626; font-weight: bold;"><%= erroBusca %></p>
			<%
				}
		
				if (termoBuscado != null && !termoBuscado.isEmpty()) {
					int total = (resultados != null) ? resultados.size() : 0;
			%>
				<div class="resultados-status">
					Aproximadamente <%= total %> resultado(s) para "<strong><%= termoBuscado %></strong>"
				</div>
			<%
					if (resultados != null && !resultados.isEmpty()) {
						for (Conteudo item : resultados) {
			%>
				<div class="resultado-item">
					<a href="<%= item.getUrl() %>"><%= item.getTitulo() %> &raquo;</a>
					<div class="resultado-url">uas.edu.br › <%= item.getUrl() %></div>
					<p class="resultado-desc"><%= item.getDescricao() %></p>
				</div>
			<%
						}
					} else {
			%>
				<p style="color: #333; font-size: 15px;">
					Nenhum resultado encontrado para <strong>"<%= termoBuscado %>"</strong>. Tente outros termos.
				</p>
			<%
					}
				}
			%>
		</div>
   		</div>
   	</div>
   	<div class="right-column">
   		<div class="info-office">
	    	<h3>Não encontrou o que estava procurando?</h3>
	    	<p> Tente encontrar em outras áreas do nosso site: </p>
	    	
	    	<div class="other-links">
		    	<a href="programas-academicos.jsp">Veja os programas acadêmicos</a>
		    	<br/>
		    	<a href="visite.jsp">Conheça nossas unidades</a>
		    	<br/>
		    	<a href="noticias-eventos.jsp">Veja notícias e eventos</a>
	    	</div>
		</div>
		
		<div class="info-office two">
			<div class="img-inside-office">
				<img src="${pageContext.request.contextPath}/img/searchimage.webp" alt="foto do evento">
			</div>
	    	<h3>Chegue lá por meio dos portais</h3>
	    	<p> Procurando algo no uas.edu? Utilize o seu Gateway para encontrar todas as informações de que precisa. </p>
	    	
	    	<div class="other-links">
		    	<a href="programas-academicos.jsp">Estudante Gateaway</a>
		    	<br/>
		    	<a href="visite.jsp">Faculdade e Serviços Gateaway</a>
	    	</div>
		</div>
		
	</div>
		
   	</div>
    
    <tags:footer />
</div>

<script>
	const searchInput = document.getElementById('searchInput');
	const clearBtn = document.getElementById('clearBtn');

	clearBtn.addEventListener('click', function() {
		searchInput.value = '';
		searchInput.focus();
	});
</script>
</body>
</html>