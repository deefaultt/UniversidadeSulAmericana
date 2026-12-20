package br.com.universidade.controller;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import br.com.universidade.dao.ConteudoDAO;
import br.com.universidade.model.Conteudo;

@WebServlet("/buscar")
public class BuscaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String termo = request.getParameter("q");

        if (termo != null && !termo.trim().isEmpty()) {
            try {
                ConteudoDAO dao = new ConteudoDAO();
                List<Conteudo> resultados = dao.buscarPorTermo(termo.trim());

                // Se encontrou 1 página exata, redireciona direto para ela:
                if (resultados.size() == 1) {
                    response.sendRedirect(resultados.get(0).getUrl());
                    return;
                }

                request.setAttribute("resultados", resultados);
                request.setAttribute("termoBuscado", termo.trim());
                
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("erroBusca", "Erro ao consultar o banco de dados.");
            }
        }

        request.getRequestDispatcher("pesquisa.jsp").forward(request, response);
    }
}