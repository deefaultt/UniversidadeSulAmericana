package br.com.universidade.controller;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import br.com.universidade.dao.*;
import br.com.universidade.model.*;

@WebServlet("/admin/crud")
public class AdminCrudServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String entidade = request.getParameter("entidade");
        String acao = request.getParameter("acao");
        String aba = request.getParameter("aba");

        if ("excluir".equals(acao) && entidade != null) {
            int id = Integer.parseInt(request.getParameter("id"));
            switch (entidade) {
                case "aluno": new AlunoDAO().excluir(id); break;
                case "area": new AreaDAO().excluir(id); break;
                case "curso": new CursoDAO().excluir(id); break;
                case "evento": new EventoDAO().excluir(id); break;
                case "usuario": new UsuarioDAO().excluir(id); break;
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/PainelAdmin.jsp?aba=" + aba);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String entidade = request.getParameter("entidade");
        String acao = request.getParameter("acao");
        String aba = request.getParameter("aba");

        switch (entidade) {
            case "area": {
                AreaDAO dao = new AreaDAO();
                Area a = new Area();
                a.setNome(request.getParameter("nome"));
                if ("atualizar".equals(acao)) {
                    a.setIdArea(Integer.parseInt(request.getParameter("idArea")));
                    dao.atualizar(a);
                } else {
                    dao.cadastrar(a);
                }
                break;
            }
            case "curso": {
                CursoDAO dao = new CursoDAO();
                Curso c = new Curso();
                c.setNome(request.getParameter("nome"));
                c.setDescricao(request.getParameter("descricao"));
                c.setDuracaoSemestres(Integer.parseInt(request.getParameter("duracaoSemestres")));
                c.setMensalidade(Double.parseDouble(request.getParameter("mensalidade")));
                c.setModalidade(request.getParameter("modalidade"));
                c.setIdArea(Integer.parseInt(request.getParameter("idArea")));
                if ("atualizar".equals(acao)) {
                    c.setIdCurso(Integer.parseInt(request.getParameter("idCurso")));
                    dao.atualizar(c);
                } else {
                    dao.cadastrar(c);
                }
                break;
            }
            case "aluno": {
                AlunoDAO dao = new AlunoDAO();
                Aluno al = new Aluno();
                al.setRa(request.getParameter("ra"));
                al.setNome(request.getParameter("nome"));
                al.setEmail(request.getParameter("email"));
                al.setSenha(request.getParameter("senha"));
                al.setTelefone(request.getParameter("telefone"));
                al.setSemestreAtual(Integer.parseInt(request.getParameter("semestreAtual")));
                al.setStatusMatricula(request.getParameter("statusMatricula"));
                String dt = request.getParameter("dataMatricula");
                if (dt != null && !dt.isEmpty()) al.setDataMatricula(LocalDate.parse(dt));
                al.setIdCurso(Integer.parseInt(request.getParameter("idCurso")));
                if ("atualizar".equals(acao)) {
                    al.setIdAluno(Integer.parseInt(request.getParameter("idAluno")));
                    dao.atualizar(al);
                } else {
                    dao.cadastrar(al);
                }
                break;
            }
            case "evento": {
                EventoDAO dao = new EventoDAO();
                Evento ev = new Evento();
                ev.setTitulo(request.getParameter("titulo"));
                ev.setDescricao(request.getParameter("descricao"));
                String dtEv = request.getParameter("dataEvento");
                if (dtEv != null && !dtEv.isEmpty()) ev.setDataEvento(LocalDateTime.parse(dtEv));
                ev.setLocalEvento(request.getParameter("localEvento"));
                ev.setPalestrante(request.getParameter("palestrante"));
                ev.setVagas(Integer.parseInt(request.getParameter("vagas")));
                String idCursoStr = request.getParameter("idCurso");
                ev.setIdCurso((idCursoStr != null && !idCursoStr.isEmpty()) ? Integer.parseInt(idCursoStr) : 0);
                if ("atualizar".equals(acao)) {
                    ev.setIdEvento(Integer.parseInt(request.getParameter("idEvento")));
                    dao.atualizar(ev);
                } else {
                    dao.cadastrar(ev);
                }
                break;
            }
            case "usuario": {
                UsuarioDAO dao = new UsuarioDAO();
                Usuario u = new Usuario();
                u.setNome(request.getParameter("nome"));
                u.setEmail(request.getParameter("email"));
                u.setSenha(request.getParameter("senha"));
                u.setTitulacao(request.getParameter("titulacao"));
                u.setNivelAcesso(request.getParameter("nivelAcesso"));
                u.setAtivo(request.getParameter("ativo") != null);
                if ("atualizar".equals(acao)) {
                    u.setIdUsuario(Integer.parseInt(request.getParameter("idUsuario")));
                    dao.atualizar(u);
                } else {
                    dao.cadastrar(u);
                }
                break;
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/PainelAdmin.jsp?aba=" + aba);
    }
}