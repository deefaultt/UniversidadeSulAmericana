package br.com.universidade.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import br.com.universidade.dao.UsuarioDAO;
import br.com.universidade.model.Usuario;

// A anotação @WebServlet faz a ligação com o action="LoginServlet" do seu formulário JSP
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Pega os dados enviados pelo formulário (atributo 'name' dos inputs)
        String email = request.getParameter("email");
        String senha = request.getParameter("senha");

        // 2. Chama o DAO para verificar no banco de dados
        UsuarioDAO dao = new UsuarioDAO();
        Usuario usuarioLogado = dao.autenticar(email, senha);

        // 3. Decide para onde mandar o usuário
        if (usuarioLogado != null) {
            // Login deu certo: salva o usuário na sessão e redireciona para a área admin
            HttpSession session = request.getSession();
            session.setAttribute("usuarioLogado", usuarioLogado);
            
            response.sendRedirect(request.getContextPath() + "/admin/PainelAdmin.jsp");
        } else {
            // Login falhou: devolve para a tela de login com mensagem de erro
            request.setAttribute("erro", "E-mail ou senha inválidos!");
            request.getRequestDispatcher("/admin/indexAdmin.jsp").forward(request, response); // Ajuste o nome do seu JSP de login
        }
    }
}