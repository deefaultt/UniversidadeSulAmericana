package br.com.universidade.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import br.com.universidade.model.Conteudo;
import br.com.universidade.factory.*;

public class ConteudoDAO {

    public List<Conteudo> buscarPorTermo(String termo) throws SQLException {
        List<Conteudo> resultados = new ArrayList<>();
        String sql = "SELECT id, titulo, descricao, url FROM conteudo_site " +
                     "WHERE titulo LIKE ? OR descricao LIKE ? OR palavras_chave LIKE ?";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            String filtro = "%" + termo + "%";
            stmt.setString(1, filtro);
            stmt.setString(2, filtro);
            stmt.setString(3, filtro);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Conteudo c = new Conteudo();
                    c.setId(rs.getInt("id"));
                    c.setTitulo(rs.getString("titulo"));
                    c.setDescricao(rs.getString("descricao"));
                    c.setUrl(rs.getString("url"));
                    resultados.add(c);
                }
            }
        }
        return resultados;
    }
}