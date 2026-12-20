package br.com.universidade.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import br.com.universidade.factory.ConnectionFactory;
import br.com.universidade.model.Curso;

public class CursoDAO {

    // CREATE - Inserir novo curso
    public void cadastrar(Curso curso) {
        String sql = "INSERT INTO cursos (nome, descricao, duracao_semestres, mensalidade, modalidade, id_area) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, curso.getNome());
            stmt.setString(2, curso.getDescricao());
            stmt.setInt(3, curso.getDuracaoSemestres());
            stmt.setDouble(4, curso.getMensalidade());
            stmt.setString(5, curso.getModalidade());
            stmt.setInt(6, curso.getIdArea());
            stmt.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao cadastrar curso: " + e.getMessage(), e);
        }
    }

    // READ - Listar todos os cursos
    public List<Curso> listar() {
        String sql = "SELECT * FROM cursos ORDER BY nome";
        List<Curso> lista = new ArrayList<>();

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Curso curso = new Curso();
                curso.setIdCurso(rs.getInt("id_curso"));
                curso.setNome(rs.getString("nome"));
                curso.setDescricao(rs.getString("descricao"));
                curso.setDuracaoSemestres(rs.getInt("duracao_semestres"));
                curso.setMensalidade(rs.getDouble("mensalidade"));
                curso.setModalidade(rs.getString("modalidade"));
                curso.setIdArea(rs.getInt("id_area"));
                lista.add(curso);
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao listar cursos: " + e.getMessage(), e);
        }
        return lista;
    }

    // READ (por ID) - Buscar um curso específico para edição
    public Curso buscarPorId(int id) {
        String sql = "SELECT * FROM cursos WHERE id_curso = ?";
        Curso curso = null;

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    curso = new Curso();
                    curso.setIdCurso(rs.getInt("id_curso"));
                    curso.setNome(rs.getString("nome"));
                    curso.setDescricao(rs.getString("descricao"));
                    curso.setDuracaoSemestres(rs.getInt("duracao_semestres"));
                    curso.setMensalidade(rs.getDouble("mensalidade"));
                    curso.setModalidade(rs.getString("modalidade"));
                    curso.setIdArea(rs.getInt("id_area"));
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao buscar curso: " + e.getMessage(), e);
        }
        return curso;
    }

    // UPDATE - Atualizar curso existente
    public void atualizar(Curso curso) {
        String sql = "UPDATE cursos SET nome = ?, descricao = ?, duracao_semestres = ?, "
                   + "mensalidade = ?, modalidade = ?, id_area = ? WHERE id_curso = ?";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, curso.getNome());
            stmt.setString(2, curso.getDescricao());
            stmt.setInt(3, curso.getDuracaoSemestres());
            stmt.setDouble(4, curso.getMensalidade());
            stmt.setString(5, curso.getModalidade());
            stmt.setInt(6, curso.getIdArea());
            stmt.setInt(7, curso.getIdCurso());
            stmt.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao atualizar curso: " + e.getMessage(), e);
        }
    }

    // DELETE - Excluir curso pelo ID
    public void excluir(int id) {
        String sql = "DELETE FROM cursos WHERE id_curso = ?";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            stmt.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao excluir curso: " + e.getMessage(), e);
        }
    }
}