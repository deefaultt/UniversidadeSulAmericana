<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="br.com.universidade.model.Usuario" %>

<%
    Usuario usuario = (Usuario) session.getAttribute("usuarioLogado");
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/admin/indexAdmin.jsp");
        return;
    }
%>

<%@ page import="java.util.List" %>
<%@ page import="br.com.universidade.dao.*" %>
<%@ page import="br.com.universidade.model.*" %>

<%

    // Lê qual aba foi clicada na URL. Se nenhuma foi clicada, o padrão é "self-service"
    String abaAtiva = request.getParameter("aba");
    if (abaAtiva == null || abaAtiva.isEmpty()) {
        abaAtiva = "self-service";
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Área Logada</title>
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/layout.css">
<style>
	
	html, body
	{
		margin: 0px 16px 0px 16px;
		padding: 0;
		background: linear-gradient(to bottom, #e8e8e8, #cccccc);
		background-attachment: fixed;
	}
	
	
	.container
	{
		margin: 0;
		padding: 0;
		display: grid;
		grid-template-columns: 2.2fr 7.8fr;
		grid-template-rows: auto 8fr auto;
	}
	
	
	.logo {
		display: flex;
		align-items: center;
		align-content: center;
		position: relative;
	}
	
	.header h1 
	{
		color: #780626;
		margin: 0;
		padding: 0;
		font-family: "Libre Baskerville", serif;
	}
	
	.header
	{
		color: #780626;
		font-family: "Libre Baskerville", serif;
		display: flex;
		flex-direction: column;
		margin-left: 12px;
	}
	
	.header h3
	{
		margin: 0;
		padding: 0;
	}
	
	.top {
	    grid-column: 1 / -1;
	    margin-top: 12px;
	    display: flex;
	    justify-content: space-between;
	    align-items: center;
	}
	
	.btn-logout {
    background-color: #780626;
    color: #ffffff;
    padding: 9px 18px;
    border-radius: 5px;
    text-decoration: none;
    font-family: "Inter", sans-serif;
    font-size: 14px;
    font-weight: 600;
    border: 1px solid #5a041c;
    transition: background-color 0.2s;
	}
	
	.btn-logout:hover {
	    background-color: #9c0832;
	}
	
	.logo img
	{
		height: 80px;
		width: auto;
	}
	
	.coluna-esquerda
	{
		grid-column: 1 / 2 ;
		background-color: #ffffff;
		border: 1px solid #d9d9d9;
		border-radius: 6px;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
		margin-top: 22px;
		font-family: "Inter", sans-serif;
		padding: 0 20px 24px 20px;
		align-self: start;
	}
	
	.divisor-menu
	{
		border: none;
		border-top: 1px solid #e5e5e5;
		margin: 0px 10px 18px 10px;
	}
	
	.caixa-titulo
	{
		background: linear-gradient(to bottom, #ffffff 0%, #ededed 100%);
		border: 1px solid #d4d4d4;
		border-radius: 5px;
		padding: 9px 14px;
		box-shadow: inset 0 1px 0 #ffffff, 0 1px 2px rgba(0, 0, 0, 0.04);
		color: #999999;
		font-size: 12px;
		font-weight: 700;
		letter-spacing: 0.4px;
		text-transform: uppercase;
	}
	
		/* Lista principal (sem bullets) */
	.lista-principal
	{
		list-style: none;
		margin: 12px 0 0 0;
		padding: 0 14px;
	}
	
	.lista-principal > li
	{
		margin-bottom: 11px;
		line-height: 1.35;
	}
	
	/* Sublista com círculos vazados (o) */
	.sublista
	{
		list-style-type: circle;
		margin: 8px 0 6px 0;
		padding-left: 22px;
	}
	
	.sublista li
	{
		margin-bottom: 7px;
		color: #333333; /* Cor do círculo vazado */
	}
	
	/* Estilo dos links */
	.bloco-links a
	{
		color: #0000ee;
		text-decoration: none;
		font-size: 15px;
	}
	
	.bloco-links a:visited
	{
		color: #551a8b; /* Roxo clássico de link já visitado, como na imagem */
	}
	
	.bloco-links a:hover
	{
		text-decoration: underline;
	}
	
	.top-header
	{
		display: flex;
		justify-content: center;
	}
	
	.top-header h2
	{
		font-weight: 400;
	}

	
	.coluna-central
	{
		grid-column: 2 / -1;
		background-color: #ffffff;
		border: 1px solid #d9d9d9;
		border-radius: 6px;
		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
		padding-left: 26px;
		padding-right: 26px;
		margin-top: 22px;
		margin-left: 24px;
		font-family: "Inter", sans-serif;
		align-self: start;
	}
	
	.top-painel ol
	{
		display: flex;
		gap: 4px;
		list-style: none;
		margin-top: 32px;
		padding: 0;
		border-bottom: 1px solid #dddddd;
	}
	
	.top-painel li
	{
		color: #0000ee;
		padding:0;
		border: 1px solid transparent; 
		border-radius: 4px 4px 0 0;    
		margin-bottom: -1px;          
		cursor: pointer;
		font-size: 15px;
	}
	
	.top-painel li a {
	display: block;
	padding: 10px 16px;
	color: #0000ee;
	text-decoration: none;
	}
	
	.top-painel li.ativa {
		background-color: #ffffff;
		border: 1px solid #dddddd;
		border-bottom-color: #ffffff;
	}
	
	.top-painel li.ativa a {
		color: #555555;
		cursor: default;
	}
	
	.conteudo-abas {
		padding: 20px 0;
	}
	
	.top-header
	{
		display: flex;
		align-content: center;
	}

	.footer
	{
		margin: 20px -32px 0 -32px;
		font-family: "Inter", sans-serif;
		grid-row: 3 / 4;
		grid-column: 1 / -1;
		margin-top: 10px;
		background-color: #ffffff;
		display: flex;
		justify-content: space-between;
		padding: 0px 12px 0px 12px;
	}
	
	.footer p
	{
		font-size: 12px;
	}
	
	.conteudo-abas {
		padding: 20px 0;
	}
	
	.painel-aba {
		display: none; /* Esconde todas as abas por padrão */
	}
	
	.painel-aba.ativo {
		display: block; /* Mostra apenas a aba com a classe "ativo" */
		animation: fadeIn 0.2s ease-in-out;
	}
	
	@keyframes fadeIn {
		from { opacity: 0; }
		to   { opacity: 1; }
	}
	
	.block.one p
	{
		font-size: 14px;
	}
</style>

<style>
@import url('https://fonts.googleapis.com/css2?family=Source+Sans+3:wght@400;700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Arvo:ital,wght@0,400;0,700;1,400;1,700&family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Libre+Baskerville:ital,wght@0,400..700;1,400..700&family=PT+Sans:ital,wght@0,400;0,700;1,400;1,700&display=swap');
@import url('https://fonts.googleapis.com/css2?family=Oswald:wght@200..700&display=swap');
</style>

<style>
    .pma-box { background: #fff; border: 1px solid #ccc; border-radius: 4px; padding: 15px; margin-bottom: 20px; }
    .pma-box h3 { margin-top: 0; border-bottom: 1px solid #eee; padding-bottom: 8px; font-size: 16px; color: #333; }
    .pma-form { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 10px; align-items: end; }
    .pma-form label { display: block; font-size: 12px; font-weight: bold; margin-bottom: 3px; color: #555; }
    .pma-form input, .pma-form select { width: 100%; padding: 6px; border: 1px solid #bbb; border-radius: 3px; box-sizing: border-box; }
    .pma-table { width: 100%; border-collapse: collapse; font-size: 13px; margin-top: 10px; }
    .pma-table th { background: #f3f3f3; border: 1px solid #ccc; padding: 8px; text-align: left; }
    .pma-table td { border: 1px solid #ddd; padding: 6px 8px; }
    .pma-table tr:nth-child(even) { background: #fafafa; }
    .pma-table tr:hover { background: #eef6ff; }
    .btn-pma { padding: 6px 12px; border: none; border-radius: 3px; cursor: pointer; font-weight: bold; text-decoration: none; display: inline-block; font-size: 12px; }
    .btn-save { background: #28a745; color: #fff; }
    .btn-edit { background: #007bff; color: #fff; }
    .btn-del { background: #dc3545; color: #fff; }
    .btn-cancel { background: #6c757d; color: #fff; }
</style>

</head>

<body>
    <div class="container">
    
		<div class="top">
		    <div class="logo">
		        <img src="${pageContext.request.contextPath}/img/other.icon.svg" alt="icone da universidade">
		        <div class="header">
		            <h3>UNIVERSIDADE</h3>
		            <h1>Sul Americana</h1>
		        </div>
		    </div>
		
		    <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Sair</a>
		</div>
    	
    	
    	<div class="coluna-esquerda">
	    	<div class="top-header">
	    		<h2>uasp.edu</h2>
	    	</div>
	    	
		<hr class="divisor-menu">
	
		<div class="bloco-links">
			<div class="caixa-titulo">LINKS</div>
	
			<ul class="lista-principal">
				<li>
					<a href="#">Lousa</a>
					<ul class="sublista">
						<li><a href="#">UAS São Paulo</a></li>
						<li><a href="#">UAS Rio De Janeiro</a></li>
						<li><a href="#">UAS Curitiba</a></li>
						<li><a href="#">UAS Interior</a></li>
					</ul>
				</li>
				<li><a href="#">E-mail do estudante</a></li>
				<li><a href="#">E-mail de docentes/funcionários</a></li>
				<li><a href="#">Busca de cronograma de cursos</a></li>
			</ul>
		</div>
    	</div>
    	
		<div class="coluna-central">
			<div class="top-painel">
				<ol>
					<li class="<%= "self-service".equals(abaAtiva) ? "ativa" : "" %>">
						<a href="?aba=self-service">Self Service</a>
					</li> 
					<li class="<%= "estudante".equals(abaAtiva) ? "ativa" : "" %>">
						<a href="?aba=estudante">Estudante</a>
					</li>  	
					<li class="<%= "cursos".equals(abaAtiva) ? "ativa" : "" %>">
						<a href="?aba=cursos">Cursos</a>
					</li>	
					<li class="<%= "eventos".equals(abaAtiva) ? "ativa" : "" %>">
						<a href="?aba=eventos">Eventos</a>
					</li>
					<li class="<%= "areas".equals(abaAtiva) ? "ativa" : "" %>">
						<a href="?aba=areas">Areas</a>
					</li>			
				</ol>
			</div>
		
			<div class="conteudo-abas">
			    <%
			        String editIdParam = request.getParameter("editId");
			        int editId = (editIdParam != null && !editIdParam.isEmpty()) ? Integer.parseInt(editIdParam) : 0;
			    %>
			
			    <% if ("self-service".equals(abaAtiva)) { %>
			        <h2>Bem-vindo ao Self Service!</h2>
			        <div class="block one">
			            <p>Valorizamos o seu feedback, portanto, sinta-se à vontade para compartilhar suas opiniões ou dúvidas enquanto navega pelas novas páginas.
			            <br><br>
			            A sua contribuição é fundamental para nos ajudar a criar a melhor experiência possível para você. Envie seus comentários sobre a experiência do usuário para: experiencia@uas.edu
			            <br><br>
			            Para obter suporte técnico sobre o Self Service da Universidade Sul Americana (UAS), entre em contato com o Service Desk da UAS pelo telefone 41988283023 ou acesse o Portal de Autoatendimento em: https://uasatendimento.com.edu.br</p>
			        </div>
			
			    <% } else if ("estudante".equals(abaAtiva)) { 
			        AlunoDAO alunoDAO = new AlunoDAO();
			        CursoDAO cursoDAO = new CursoDAO();
			        List<Aluno> listaAlunos = alunoDAO.listar();
			        List<Curso> listaCursos = cursoDAO.listar();
			        Aluno alunoEdit = (editId > 0) ? alunoDAO.buscarPorId(editId) : null;
			    %>
			        <h2>Gerenciar Alunos </h2>
			        
			        <div class="pma-box">
			            <h3><%= (alunoEdit != null) ? "Editando Aluno ID #" + alunoEdit.getIdAluno() : "Inserir Novo Aluno" %></h3>
			            <form class="pma-form" action="<%= request.getContextPath() %>/admin/crud" method="post">
			                <input type="hidden" name="entidade" value="aluno">
			                <input type="hidden" name="aba" value="estudante">
			                <input type="hidden" name="acao" value="<%= (alunoEdit != null) ? "atualizar" : "cadastrar" %>">
			                <% if (alunoEdit != null) { %>
			                    <input type="hidden" name="idAluno" value="<%= alunoEdit.getIdAluno() %>">
			                <% } %>
			
			                <div><label>RA</label><input type="text" name="ra" required value="<%= (alunoEdit != null) ? alunoEdit.getRa() : "" %>"></div>
			                <div><label>Nome</label><input type="text" name="nome" required value="<%= (alunoEdit != null) ? alunoEdit.getNome() : "" %>"></div>
			                <div><label>E-mail</label><input type="email" name="email" required value="<%= (alunoEdit != null) ? alunoEdit.getEmail() : "" %>"></div>
			                <div><label>Senha</label><input type="text" name="senha" required value="<%= (alunoEdit != null) ? alunoEdit.getSenha() : "" %>"></div>
			                <div><label>Telefone</label><input type="text" name="telefone" value="<%= (alunoEdit != null && alunoEdit.getTelefone() != null) ? alunoEdit.getTelefone() : "" %>"></div>
			                <div><label>Semestre</label><input type="number" name="semestreAtual" min="1" value="<%= (alunoEdit != null) ? alunoEdit.getSemestreAtual() : 1 %>"></div>
			                <div>
			                    <label>Status</label>
			                    <select name="statusMatricula">
			                        <option value="ativo" <%= (alunoEdit != null && "ativo".equals(alunoEdit.getStatusMatricula())) ? "selected" : "" %>>Ativo</option>
			                        <option value="trancado" <%= (alunoEdit != null && "trancado".equals(alunoEdit.getStatusMatricula())) ? "selected" : "" %>>Trancado</option>
			                        <option value="concluido" <%= (alunoEdit != null && "concluido".equals(alunoEdit.getStatusMatricula())) ? "selected" : "" %>>Concluído</option>
			                    </select>
			                </div>
			                <div><label>Data Matrícula</label><input type="date" name="dataMatricula" value="<%= (alunoEdit != null && alunoEdit.getDataMatricula() != null) ? alunoEdit.getDataMatricula() : "" %>"></div>
			                <div>
			                    <label>Curso</label>
			                    <select name="idCurso" required>
			                        <% for (Curso c : listaCursos) { %>
			                            <option value="<%= c.getIdCurso() %>" <%= (alunoEdit != null && alunoEdit.getIdCurso() == c.getIdCurso()) ? "selected" : "" %>><%= c.getNome() %></option>
			                        <% } %>
			                    </select>
			                </div>
			                <div>
			                    <button type="submit" class="btn-pma btn-save"><%= (alunoEdit != null) ? "Salvar Alterações" : "Inserir" %></button>
			                    <% if (alunoEdit != null) { %><a href="?aba=estudante" class="btn-pma btn-cancel">Cancelar</a><% } %>
			                </div>
			            </form>
			        </div>
			
			        <table class="pma-table">
			            <thead>
			                <tr><th>ID</th><th>RA</th><th>Nome</th><th>E-mail</th><th>Semestre</th><th>Status</th><th>ID Curso</th><th>Ações</th></tr>
			            </thead>
			            <tbody>
			                <% for (Aluno a : listaAlunos) { %>
			                <tr>
			                    <td><%= a.getIdAluno() %></td>
			                    <td><%= a.getRa() %></td>
			                    <td><%= a.getNome() %></td>
			                    <td><%= a.getEmail() %></td>
			                    <td><%= a.getSemestreAtual() %>º</td>
			                    <td><%= a.getStatusMatricula() %></td>
			                    <td><%= a.getIdCurso() %></td>
			                    <td>
			                        <a href="?aba=estudante&editId=<%= a.getIdAluno() %>" class="btn-pma btn-edit">Editar</a>
			                        <a href="<%= request.getContextPath() %>/admin/crud?entidade=aluno&acao=excluir&aba=estudante&id=<%= a.getIdAluno() %>" class="btn-pma btn-del" onclick="return confirm('Excluir este aluno?')">Excluir</a>
			                    </td>
			                </tr>
			                <% } %>
			            </tbody>
			        </table>
			
			    <% } else if ("cursos".equals(abaAtiva)) { 
			        CursoDAO cursoDAO = new CursoDAO();
			        AreaDAO areaDAO = new AreaDAO();
			        List<Curso> listaCursos = cursoDAO.listar();
			        List<Area> listaAreas = areaDAO.listar();
			        Curso cursoEdit = (editId > 0) ? cursoDAO.buscarPorId(editId) : null;
			    %>
			        <h2>Gerenciar Cursos </h2>
			
			        <div class="pma-box">
			            <h3><%= (cursoEdit != null) ? "Editando Curso ID #" + cursoEdit.getIdCurso() : "Inserir Novo Curso" %></h3>
			            <form class="pma-form" action="<%= request.getContextPath() %>/admin/crud" method="post">
			                <input type="hidden" name="entidade" value="curso">
			                <input type="hidden" name="aba" value="cursos">
			                <input type="hidden" name="acao" value="<%= (cursoEdit != null) ? "atualizar" : "cadastrar" %>">
			                <% if (cursoEdit != null) { %>
			                    <input type="hidden" name="idCurso" value="<%= cursoEdit.getIdCurso() %>">
			                <% } %>
			
			                <div><label>Nome do Curso</label><input type="text" name="nome" required value="<%= (cursoEdit != null) ? cursoEdit.getNome() : "" %>"></div>
			                <div><label>Descrição</label><input type="text" name="descricao" value="<%= (cursoEdit != null && cursoEdit.getDescricao() != null) ? cursoEdit.getDescricao() : "" %>"></div>
			                <div><label>Duração (Semestres)</label><input type="number" name="duracaoSemestres" required value="<%= (cursoEdit != null) ? cursoEdit.getDuracaoSemestres() : 8 %>"></div>
			                <div><label>Mensalidade (R$)</label><input type="number" step="0.01" name="mensalidade" required value="<%= (cursoEdit != null) ? cursoEdit.getMensalidade() : "" %>"></div>
			                <div>
			                    <label>Modalidade</label>
			                    <select name="modalidade">
			                        <option value="Presencial" <%= (cursoEdit != null && "Presencial".equals(cursoEdit.getModalidade())) ? "selected" : "" %>>Presencial</option>
			                        <option value="EAD" <%= (cursoEdit != null && "EAD".equals(cursoEdit.getModalidade())) ? "selected" : "" %>>EAD</option>
			                        <option value="Semipresencial" <%= (cursoEdit != null && "Semipresencial".equals(cursoEdit.getModalidade())) ? "selected" : "" %>>Semipresencial</option>
			                    </select>
			                </div>
			                <div>
			                    <label>Área</label>
			                    <select name="idArea" required>
			                        <% for (Area ar : listaAreas) { %>
			                            <option value="<%= ar.getIdArea() %>" <%= (cursoEdit != null && cursoEdit.getIdArea() == ar.getIdArea()) ? "selected" : "" %>><%= ar.getNome() %></option>
			                        <% } %>
			                    </select>
			                </div>
			                <div>
			                    <button type="submit" class="btn-pma btn-save"><%= (cursoEdit != null) ? "Salvar Alterações" : "Inserir" %></button>
			                    <% if (cursoEdit != null) { %><a href="?aba=cursos" class="btn-pma btn-cancel">Cancelar</a><% } %>
			                </div>
			            </form>
			        </div>
			
			        <table class="pma-table">
			            <thead>
			                <tr><th>ID</th><th>Nome</th><th>Modalidade</th><th>Duração</th><th>Mensalidade</th><th>ID Área</th><th>Ações</th></tr>
			            </thead>
			            <tbody>
			                <% for (Curso c : listaCursos) { %>
			                <tr>
			                    <td><%= c.getIdCurso() %></td>
			                    <td><%= c.getNome() %></td>
			                    <td><%= c.getModalidade() %></td>
			                    <td><%= c.getDuracaoSemestres() %> sem.</td>
			                    <td>R$ <%= String.format("%.2f", c.getMensalidade()) %></td>
			                    <td><%= c.getIdArea() %></td>
			                    <td>
			                        <a href="?aba=cursos&editId=<%= c.getIdCurso() %>" class="btn-pma btn-edit">Editar</a>
			                        <a href="<%= request.getContextPath() %>/admin/crud?entidade=curso&acao=excluir&aba=cursos&id=<%= c.getIdCurso() %>" class="btn-pma btn-del" onclick="return confirm('Excluir este curso?')">Excluir</a>
			                    </td>
			                </tr>
			                <% } %>
			            </tbody>
			        </table>
			
			    <% } else if ("eventos".equals(abaAtiva)) { 
			        EventoDAO eventoDAO = new EventoDAO();
			        CursoDAO cursoDAO = new CursoDAO();
			        List<Evento> listaEventos = eventoDAO.listar();
			        List<Curso> listaCursos = cursoDAO.listar();
			        Evento eventoEdit = (editId > 0) ? eventoDAO.buscarPorId(editId) : null;
			    %>
			        <h2>Gerenciar Eventos </h2>
			
			        <div class="pma-box">
			            <h3><%= (eventoEdit != null) ? "Editando Evento ID #" + eventoEdit.getIdEvento() : "Inserir Novo Evento" %></h3>
			            <form class="pma-form" action="<%= request.getContextPath() %>/admin/crud" method="post">
			                <input type="hidden" name="entidade" value="evento">
			                <input type="hidden" name="aba" value="eventos">
			                <input type="hidden" name="acao" value="<%= (eventoEdit != null) ? "atualizar" : "cadastrar" %>">
			                <% if (eventoEdit != null) { %>
			                    <input type="hidden" name="idEvento" value="<%= eventoEdit.getIdEvento() %>">
			                <% } %>
			
			                <div><label>Título</label><input type="text" name="titulo" required value="<%= (eventoEdit != null) ? eventoEdit.getTitulo() : "" %>"></div>
			                <div><label>Descrição</label><input type="text" name="descricao" value="<%= (eventoEdit != null && eventoEdit.getDescricao() != null) ? eventoEdit.getDescricao() : "" %>"></div>
			                <div><label>Data e Hora</label><input type="datetime-local" name="dataEvento" required value="<%= (eventoEdit != null && eventoEdit.getDataEvento() != null) ? eventoEdit.getDataEvento().toString().substring(0, 16) : "" %>"></div>
			                <div><label>Local</label><input type="text" name="localEvento" required value="<%= (eventoEdit != null) ? eventoEdit.getLocalEvento() : "" %>"></div>
			                <div><label>Palestrante</label><input type="text" name="palestrante" value="<%= (eventoEdit != null && eventoEdit.getPalestrante() != null) ? eventoEdit.getPalestrante() : "" %>"></div>
			                <div><label>Vagas</label><input type="number" name="vagas" required value="<%= (eventoEdit != null) ? eventoEdit.getVagas() : 50 %>"></div>
			                <div>
			                    <label>Curso Vinculado (Opcional)</label>
			                    <select name="idCurso">
			                        <option value="">-- Geral / Todos --</option>
			                        <% for (Curso c : listaCursos) { %>
			                            <option value="<%= c.getIdCurso() %>" <%= (eventoEdit != null && eventoEdit.getIdCurso() == c.getIdCurso()) ? "selected" : "" %>><%= c.getNome() %></option>
			                        <% } %>
			                    </select>
			                </div>
			                <div>
			                    <button type="submit" class="btn-pma btn-save"><%= (eventoEdit != null) ? "Salvar Alterações" : "Inserir" %></button>
			                    <% if (eventoEdit != null) { %><a href="?aba=eventos" class="btn-pma btn-cancel">Cancelar</a><% } %>
			                </div>
			            </form>
			        </div>
			
			        <table class="pma-table">
			            <thead>
			                <tr><th>ID</th><th>Título</th><th>Data/Hora</th><th>Local</th><th>Palestrante</th><th>Vagas</th><th>Ações</th></tr>
			            </thead>
			            <tbody>
			                <% for (Evento ev : listaEventos) { %>
			                <tr>
			                    <td><%= ev.getIdEvento() %></td>
			                    <td><%= ev.getTitulo() %></td>
			                    <td><%= ev.getDataEvento() %></td>
			                    <td><%= ev.getLocalEvento() %></td>
			                    <td><%= ev.getPalestrante() %></td>
			                    <td><%= ev.getVagas() %></td>
			                    <td>
			                        <a href="?aba=eventos&editId=<%= ev.getIdEvento() %>" class="btn-pma btn-edit">Editar</a>
			                        <a href="<%= request.getContextPath() %>/admin/crud?entidade=evento&acao=excluir&aba=eventos&id=<%= ev.getIdEvento() %>" class="btn-pma btn-del" onclick="return confirm('Excluir este evento?')">Excluir</a>
			                    </td>
			                </tr>
			                <% } %>
			            </tbody>
			        </table>
			
			    <% } else if ("areas".equals(abaAtiva)) { 
			        AreaDAO areaDAO = new AreaDAO();
			        List<Area> listaAreas = areaDAO.listar();
			        Area areaEdit = (editId > 0) ? areaDAO.buscarPorId(editId) : null;
			    %>
			        <h2>Gerenciar Áreas </h2>
			
			        <div class="pma-box">
			            <h3><%= (areaEdit != null) ? "Editando Área ID #" + areaEdit.getIdArea() : "Inserir Nova Área" %></h3>
			            <form class="pma-form" action="<%= request.getContextPath() %>/admin/crud" method="post">
			                <input type="hidden" name="entidade" value="area">
			                <input type="hidden" name="aba" value="areas">
			                <input type="hidden" name="acao" value="<%= (areaEdit != null) ? "atualizar" : "cadastrar" %>">
			                <% if (areaEdit != null) { %>
			                    <input type="hidden" name="idArea" value="<%= areaEdit.getIdArea() %>">
			                <% } %>
			
			                <div><label>Nome da Área</label><input type="text" name="nome" required value="<%= (areaEdit != null) ? areaEdit.getNome() : "" %>"></div>
			                <div>
			                    <button type="submit" class="btn-pma btn-save"><%= (areaEdit != null) ? "Salvar Alterações" : "Inserir" %></button>
			                    <% if (areaEdit != null) { %><a href="?aba=areas" class="btn-pma btn-cancel">Cancelar</a><% } %>
			                </div>
			            </form>
			        </div>
			
			        <table class="pma-table">
			            <thead>
			                <tr><th>ID</th><th>Nome</th><th>Ações</th></tr>
			            </thead>
			            <tbody>
			                <% for (Area ar : listaAreas) { %>
			                <tr>
			                    <td><%= ar.getIdArea() %></td>
			                    <td><%= ar.getNome() %></td>
			                    <td>
			                        <a href="?aba=areas&editId=<%= ar.getIdArea() %>" class="btn-pma btn-edit">Editar</a>
			                        <a href="<%= request.getContextPath() %>/admin/crud?entidade=area&acao=excluir&aba=areas&id=<%= ar.getIdArea() %>" class="btn-pma btn-del" onclick="return confirm('Excluir esta área?')">Excluir</a>
			                    </td>
			                </tr>
			                <% } %>
			            </tbody>
			        </table>
			
			    <% } else if ("usuarios".equals(abaAtiva)) { 
			        UsuarioDAO usuarioDAO = new UsuarioDAO();
			        List<Usuario> listaUsuarios = usuarioDAO.listar();
			        Usuario userEdit = (editId > 0) ? usuarioDAO.buscarPorId(editId) : null;
			    %>
			        <h2>Gerenciar Usuários / Professores </h2>
			
			        <div class="pma-box">
			            <h3><%= (userEdit != null) ? "Editando Usuário ID #" + userEdit.getIdUsuario() : "Inserir Novo Usuário" %></h3>
			            <form class="pma-form" action="<%= request.getContextPath() %>/admin/crud" method="post">
			                <input type="hidden" name="entidade" value="usuario">
			                <input type="hidden" name="aba" value="usuarios">
			                <input type="hidden" name="acao" value="<%= (userEdit != null) ? "atualizar" : "cadastrar" %>">
			                <% if (userEdit != null) { %>
			                    <input type="hidden" name="idUsuario" value="<%= userEdit.getIdUsuario() %>">
			                <% } %>
			
			                <div><label>Nome</label><input type="text" name="nome" required value="<%= (userEdit != null) ? userEdit.getNome() : "" %>"></div>
			                <div><label>E-mail</label><input type="email" name="email" required value="<%= (userEdit != null) ? userEdit.getEmail() : "" %>"></div>
			                <div><label>Senha</label><input type="text" name="senha" required value="<%= (userEdit != null) ? userEdit.getSenha() : "" %>"></div>
			                <div><label>Titulação</label><input type="text" name="titulacao" placeholder="Ex: Mestre, Doutor" value="<%= (userEdit != null && userEdit.getTitulacao() != null) ? userEdit.getTitulacao() : "" %>"></div>
			                <div>
			                    <label>Nível de Acesso</label>
			                    <select name="nivelAcesso">
			                        <option value="professor" <%= (userEdit != null && "professor".equals(userEdit.getNivelAcesso())) ? "selected" : "" %>>Professor</option>
			                        <option value="admin" <%= (userEdit != null && "admin".equals(userEdit.getNivelAcesso())) ? "selected" : "" %>>Admin</option>
			                    </select>
			                </div>
			                <div>
			                    <label><input type="checkbox" name="ativo" style="width:auto;" <%= (userEdit == null || userEdit.isAtivo()) ? "checked" : "" %>> Usuário Ativo</label>
			                </div>
			                <div>
			                    <button type="submit" class="btn-pma btn-save"><%= (userEdit != null) ? "Salvar Alterações" : "Inserir" %></button>
			                    <% if (userEdit != null) { %><a href="?aba=usuarios" class="btn-pma btn-cancel">Cancelar</a><% } %>
			                </div>
			            </form>
			        </div>
			
			        <table class="pma-table">
			            <thead>
			                <tr><th>ID</th><th>Nome</th><th>E-mail</th><th>Titulação</th><th>Nível</th><th>Ativo</th><th>Ações</th></tr>
			            </thead>
			            <tbody>
			                <% for (Usuario u : listaUsuarios) { %>
			                <tr>
			                    <td><%= u.getIdUsuario() %></td>
			                    <td><%= u.getNome() %></td>
			                    <td><%= u.getEmail() %></td>
			                    <td><%= u.getTitulacao() %></td>
			                    <td><%= u.getNivelAcesso() %></td>
			                    <td><%= u.isAtivo() ? "Sim" : "Não" %></td>
			                    <td>
			                        <a href="?aba=usuarios&editId=<%= u.getIdUsuario() %>" class="btn-pma btn-edit">Editar</a>
			                        <a href="<%= request.getContextPath() %>/admin/crud?entidade=usuario&acao=excluir&aba=usuarios&id=<%= u.getIdUsuario() %>" class="btn-pma btn-del" onclick="return confirm('Excluir este usuário?')">Excluir</a>
			                    </td>
			                </tr>
			                <% } %>
			            </tbody>
			        </table>
			    <% } %>
			</div>
		</div>
	    	
		<div class="footer">
			<p>Feedback, comentários, sugestões? <a href="">Envie um e-mail</a></p>
			<p>© 2026 Universidade Sul Americana Portal do Professor</p>
		</div>
    	
    </div>
</body>
</html>