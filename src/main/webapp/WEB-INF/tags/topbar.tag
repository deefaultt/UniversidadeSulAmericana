<%@ tag language="java" pageEncoding="UTF-8" %>
<%-- Se seu projeto usar javax.servlet.jsp.jstl (Java EE / Tomcat 9), troque "jakarta.tags.core" por "http://java.sun.com/jsp/jstl/core" --%>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');

.topo {
	background-color: #960e32;
	display: grid;
	grid-template-columns: repeat(2, auto);
	align-content: center;
	align-items: center;
	gap: 12px 16px;
	color: #fff;
	padding: clamp(10px, 1.5vw, 16px) clamp(12px, 2vw, 20px);
	position: relative;
}

.logo {
	display: flex;
	align-items: center;
}

.logo img {
	height: clamp(38px, 5vw, 60px);
	width: auto;
	display: block;
	border-right: 1px solid #fff;
	padding-right: 8px;
}

.inside_logo {
	display: flex;
	flex-direction: column;
	justify-content: center;
	font-family: "Libre Baskerville", serif;
	margin-left: 8px;
}

.inside_logo h2,
.inside_logo h4 {
	margin: 0;
	padding: 0;
	line-height: 1.15;
}

.inside_logo h4:first-child {
	font-size: clamp(16px, 1.1vw, 12px);
	letter-spacing: 1px;
	font-weight: 400;
}

.inside_logo h2 {
	font-size: clamp(20px, 2.2vw, 24px);
	font-weight: 700;
	letter-spacing: 0.5px;
}

.inside_logo h4:last-child {
	font-size: clamp(10px, 1.1vw, 12px);
	font-weight: 400;
	margin-top: 2px;
}

.nav {
	grid-column: 2;
	padding: 0;
	display: flex;
	justify-content: flex-end;
	align-items: center;
}

.nav ol {
	display: flex;
	flex-wrap: wrap;
	justify-content: flex-end;
	gap: clamp(8px, 1.5vw, 18px);
	margin: 0;
	padding: 0;
}

.nav ol li {
	list-style-type: none;
	font-weight: 600;
	font-size: clamp(13px, 1.4vw, 18px);
}

.nav a,
.top-bar-bottom ol li a,
.mobile-drawer a {
	text-decoration: none;
	color: inherit;
}

.top-bar-bottom {
	background-color: #780626;
	display: grid;
	grid-template-columns: subgrid;
	align-items: center;
	justify-items: end;
	color: #fff;
	padding: clamp(8px, 1.2vw, 12px) clamp(12px, 2vw, 20px);
}

.top-bar-bottom ol {
	grid-column: 2;
	display: flex;
	flex-wrap: wrap;
	justify-content: flex-end;
	gap: clamp(10px, 2vw, 24px);
	margin: 0;
	padding: 0;
	list-style: none;
}

.top-bar-bottom ol li {
	font-size: clamp(13px, 1.4vw, 18px);
	font-weight: 600;
}

/* Elementos do hambúrguer ocultos no desktop e tablet */
.menu-toggle,
.hamburger-btn,
.mobile-drawer,
.menu-overlay {
	display: none;
}




/* Breakpoint mobile: logo centralizado + menu lateral bloqueante */
@media all and (max-width: 60em) {
	html:has(.menu-toggle:checked),
	body:has(.menu-toggle:checked) {
		overflow: hidden;
		height: 100%;
	}

	.topo,
	.top-bar-bottom {
		grid-column: 1 / -1;
	}

	.topo {
		grid-template-columns: 1fr auto;
		align-items: center;
		padding: 24px 16px;
		min-height: 70px;
	}

	.logo img {
		height: 52px;
		margin-left: 0px;
		padding-left: 0px;
	}
	
	.logo {
		grid-column: 1;
		justify-self: start;
	}

	/* Esconde os links tradicionais */
	.nav,
	.top-bar-bottom ol {
		display: none;
	}

	/* Mantém a faixa vermelha inferior visível abaixo do topo */
	.top-bar-bottom {
		display: block;
		min-height: 22px;
		padding: 0;
	}

	/* Botão hambúrguer */
	.hamburger-btn {
		grid-column: 3;
		justify-self: end;
		display: flex;
		flex-direction: column;
		justify-content: center;
		gap: 5px;
		width: 36px;
		height: 36px;
		cursor: pointer;
		padding: 4px;
		box-sizing: border-box;
	}

	.hamburger-btn span {
		display: block;
		width: 100%;
		height: 3px;
		background-color: #ffffff;
	}

	/* Bloqueia cliques no restante da tela quando aberto */
	.menu-overlay {
		display: block;
		position: fixed;
		inset: 0;
		background-color: rgba(0, 0, 0, 0.65);
		opacity: 0;
		pointer-events: none;
		transition: opacity 0.3s ease;
		z-index: 9998;
	}

	.menu-toggle:checked ~ .menu-overlay {
		opacity: 1;
		pointer-events: auto;
	}

	/* Gaveta lateral fixa */
	.mobile-drawer {
		display: flex;
		flex-direction: column;
		position: fixed;
		top: 0;
		right: 0;
		width: 100vw;
		height: 100dvh;
		background-color: #780626;
		z-index: 9999;
		overflow-y: auto;
		transform: translateX(100%);
		transition: transform 0.3s ease;
		box-shadow: -4px 0 16px rgba(0, 0, 0, 0.45);
	}

	.menu-toggle:checked ~ .mobile-drawer {
		transform: translateX(0);
	}

	.drawer-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		background-color: #960e32;
		padding: 16px;
		border-bottom: 1px solid rgba(255, 255, 255, 0.25);
	}

	.drawer-header span {
		font-family: "Libre Baskerville", serif;
		font-weight: 700;
		font-size: 16px;
		letter-spacing: 0.5px;
	}

	.close-btn {
		font-size: 30px;
		line-height: 1;
		cursor: pointer;
		padding: 0 6px;
		color: #ffffff;
	}

	.mobile-drawer ol {
		list-style: none;
		margin: 0;
		padding: 0;
		display: flex;
		flex-direction: column;
	}

	.mobile-drawer ol li {
		border-bottom: 1px solid rgba(255, 255, 255, 0.15);
		font-weight: 600;
		font-size: 16px;
	}

	.mobile-drawer ol li a {
		display: block;
		padding: 14px 18px;
	}

}
</style>

<header class="topo">
	<div class="logo">
		<img src="${pageContext.request.contextPath}/img/gemini-svg.svg" alt="Logo UAS">
		<div class="inside_logo">
			<h4>UNIVERSIDADE</h4>
			<h2>SUL AMERICANA</h2>
			<h4>A melhor faculdade é sempre no Brasil.</h4>
		</div>
	</div>

	<input type="checkbox" id="menu-toggle" class="menu-toggle" aria-label="Abrir menu">
	<label for="menu-toggle" class="hamburger-btn" aria-label="Menu">
		<span></span>
		<span></span>
		<span></span>
	</label>

	<div class="menu-overlay" aria-hidden="true"></div>

	<nav class="nav" aria-label="Navegação principal">
		<ol>
			<li><a href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
			<li><a href="${pageContext.request.contextPath}/admin/indexAdmin.jsp">Professor</a></li>
			<li><a href="${pageContext.request.contextPath}/estudante.jsp">Estudante</a></li>
			<li><a href="${pageContext.request.contextPath}/noticias-eventos.jsp">Novidades</a></li>
			<li><a href="${pageContext.request.contextPath}/noticias-eventos.jsp">Eventos</a></li>
			<li><a href="${pageContext.request.contextPath}/visite.jsp">Visite</a></li>
			<li><a href="${pageContext.request.contextPath}/pesquisa.jsp">Pesquisa</a></li>
		</ol>
	</nav>

	<nav class="mobile-drawer" aria-label="Menu mobile">
		<div class="drawer-header">
			<span>MENU</span>
			<label for="menu-toggle" class="close-btn" aria-label="Fechar menu">&times;</label>
		</div>
		<ol>
			<li><a href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
			<li><a href="${pageContext.request.contextPath}/estudante.jsp">Estudante</a></li>
			<li><a href="${pageContext.request.contextPath}/noticias-eventos.jsp">Novidades</a></li>
			<li><a href="${pageContext.request.contextPath}/noticias-eventos.jsp">Eventos</a></li>
			<li><a href="${pageContext.request.contextPath}/visite.jsp">Visite</a></li>
			<li><a href="${pageContext.request.contextPath}/pesquisa.jsp">Pesquisa</a></li>
		</ol>
		<ol>
			<li><a href="${pageContext.request.contextPath}/programas-academicos.jsp">Programas Acadêmicos</a></li>
			<li><a href="${pageContext.request.contextPath}/pesquisas-cientificas.jsp">Pesquisas Científicas</a></li>
			<li><a href="${pageContext.request.contextPath}/solucoes-corporativas.jsp">Corporativo</a></li>
			<li><a href="${pageContext.request.contextPath}/carreiras.jsp">Carreiras</a></li>
			<li><a href="${pageContext.request.contextPath}/sobre.jsp">Sobre</a></li>
		</ol>
	</nav>
</header>

<div class="top-bar-bottom">
	<ol>
		<li><a href="${pageContext.request.contextPath}/programas-academicos.jsp">Programas Acadêmicos</a></li>
		<li><a href="${pageContext.request.contextPath}/pesquisas-cientificas.jsp">Pesquisas Científicas</a></li>
		<li><a href="${pageContext.request.contextPath}/solucoes-corporativas.jsp">Corporativo</a></li>
		<li><a href="${pageContext.request.contextPath}/carreiras.jsp">Carreiras</a></li>
		<li><a href="${pageContext.request.contextPath}/sobre.jsp">Sobre</a></li>
	</ol>
</div>
