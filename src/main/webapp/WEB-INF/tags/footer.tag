<%@ tag language="java" pageEncoding="UTF-8"%>

<style>
.rodape {
	grid-column: 1 / -1; 
	grid-row: 5;
	background-color: #780626;
	display: grid;
	grid-template-columns: repeat(6, 1fr);
	grid-template-rows: auto auto auto;	
	padding: 0 20px 0 20px;
}

.rodape-one {
	grid-column: 1 / 7;
	grid-row: 1 / 2;
	display: flex; 
	flex-wrap: wrap;
	gap: 16px;
	padding: clamp(24px, 4vw, 40px) 0px 20px 0px;
	align-items: center;
	justify-content: space-between;
}

.rodape-two {
	grid-row: 2 / 3;
	display: grid;
	grid-column: 1 / 7;
	grid-template-columns: subgrid;
	grid-template-rows: subgrid;
	margin-bottom: clamp(24px, 4vw, 40px);
}

.cursos-campus {
	grid-column: 1 / 4;
	padding-right: 22px;
}

.escritorios-divisoes {
	grid-column: 4 / 6;
	padding-right: 22px;
}

.ferramentas {
	padding-right: 6px;	
}

.rodape-one img {
	height: clamp(32px, 5vw, 50px);
	width: auto;
}

.rodape-one div:first-of-type {
	display: flex;	
	align-items: center;
	gap: 12px;
}

.rodape-one div:first-of-type h1 {
	font-family: "Libre Baskerville", serif;
	font-size: clamp(1.25rem, 3vw, 2rem);
	margin: 0;
	padding: 0;
}

.icons {
	display: flex;
	align-items: center;
	gap: clamp(12px, 2vw, 22px);
	padding-right: 6px;
}

.icons h2 {
	font-size: clamp(1rem, 2.2vw, 1.5rem);
	margin: 0;
	padding: 0;
	font-weight: 1000;
}

.icons img {
	width: clamp(22px, 3vw, 32px);
	height: auto;
	filter: brightness(0) invert(1);	
}

.rodape-two h4 {
	font-size: clamp(0.85rem, 1.5vw, 1rem);
}

.faculdades {
	display: flex;
	flex-wrap: wrap;
}

.cursos-campus ol {
	margin: 0;
	padding: 0;
	list-style-type: none;
}

.faculdades ol {
	margin-right: 22px;
}

.escritorios-divisoes ol {
	margin: 0;
	padding: 0;
	list-style-type: none;
}

.escritorios-divisoes .rh {
	display: flex;
	flex-wrap: wrap;
	gap: 0 22px;
}

.ferramentas ol {
	margin: 0;
	padding: 0;
	list-style-type: none;
}

.rodape-two li {
	font-size: clamp(12px, 1.4vw, 14px);
	margin-bottom: 6px;
}

.rodape-final {
	border-top: 1px solid white;
	background-color: #000000;
	grid-column: 1 / 7;
	margin: 0 -20px;
}

.rodape-final p {
	margin: 10px 20px;
	padding: 0;
	font-size: clamp(12px, 1.4vw, 14px);
}

/* Breakpoint intermediário (tablets / telas médias) */
@media all and (max-width: 60em) {
	.rodape-two {
		display: flex;
		flex-direction: column;
		gap: 24px;
	}

	.cursos-campus,
	.escritorios-divisoes,
	.ferramentas {
		padding-right: 0;
	}
}

/* Breakpoint para celulares menores */
@media all and (max-width: 30em) {
	.faculdades,
	.escritorios-divisoes .rh {
		flex-direction: column;
	}
}
</style>

<footer class="rodape">
	<div class="rodape-one">
		<div>
			<img src="${pageContext.request.contextPath}/img/icon.svg" alt="icone da universidade">
			<h1>Sul Americana</h1>
		</div>    	
		
		<div class="icons">
		    <h2>#UdaAS</h2>
			<img src="${pageContext.request.contextPath}/img/face.svg" alt="icone rede social">
			<img src="${pageContext.request.contextPath}/img/twitter.svg" alt="icone rede social">
			<img src="${pageContext.request.contextPath}/img/insta.svg" alt="icone rede social">
		</div>
	</div>
	
	<div class="rodape-two">
		<div class="cursos-campus">
			<h4>CURSOS E CAMPUS</h4>
			<hr>
			<div class="faculdades">
    			<ol>
					<li>Artes e Ciências</li>    
					<li>Negócios</li> 
					<li>Educação</li> 	
					<li>Engenharias e Computação</li>    
					<li>Escola de Graduação</li> 
					<li>Hospitalidade</li> 							
    			</ol>
    		
    			<ol>
					<li>Informações e Comunicações</li>    
					<li>Direito</li> 
					<li>Medicina</li> 	
					<li>Musica</li>    
					<li>Enfermagem</li> 							
    			</ol>
    			
    			<ol>
					<li>Farmácia</li>    
					<li>Saude Pública</li> 
					<li>Relações Públicas</li> 							
    			</ol>
			</div>
		</div>
		
		<div class="escritorios-divisoes">
			<h4>ESCRITÓRIOS E DIVISÕES</h4>
			<hr>
			<div class="rh">
				<ol>
					<li>Trabalhando na UAS</li>
					<li>Admissões de Graduação</li>
					<li>Auxílio Financeiro e Bolsas de Estudo</li>
					<li>Tesouraria (pagamento de taxas)</li>
					<li>Serviços para Veteranos e Militares</li>
					<li>Recursos para Pessoas com Deficiência</li>						
				</ol> 
				
				<ol>
					<li>Recursos Humanos</li>
					<li>Segurança do Campus</li>
					<li>Todos os Escritórios e Divisões</li>
				</ol>  			
			</div>
		</div>
		
		<div class="ferramentas">
			<h4>FERRAMENTAS</h4>
			<hr>
			<ol>
				<li>Alertas</li>
				<li>Email do Campus</li>
				<li>my.sc.admin</li>
				<li>Lousa</li>
				<li>PeopleSoft</li>
			</ol>
		</div>
	</div>
	
	<div class="rodape-final">
		<p>© Universidade Sul Americana | Este projeto é fictício, sem fins lucrativos.</p>
	</div>
</footer>