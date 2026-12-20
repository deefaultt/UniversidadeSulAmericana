package br.com.universidade.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import br.com.universidade.factory.ConnectionFactory;
import br.com.universidade.model.Aluno;

public class AlunoDAO {

	// CREATE ALUNO
	public void cadastrar(Aluno aluno) {
		String sql = "INSERT INTO alunos (ra, nome, email, senha, telefone, semestre_atual, status_matricula, data_matricula, id_curso) "
				   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, aluno.getRa());
			stmt.setString(2, aluno.getNome());
			stmt.setString(3, aluno.getEmail());
			stmt.setString(4, aluno.getSenha());
			stmt.setString(5, aluno.getTelefone());
			stmt.setInt(6, aluno.getSemestreAtual() > 0 ? aluno.getSemestreAtual() : 1);
			stmt.setString(7, aluno.getStatusMatricula() != null ? aluno.getStatusMatricula() : "ativo");
			stmt.setDate(8, aluno.getDataMatricula() != null ? Date.valueOf(aluno.getDataMatricula()) : null);
			stmt.setInt(9, aluno.getIdCurso());
			stmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao cadastrar aluno: " + e.getMessage(), e);
		}
	}

	// READ ALUNOS
	public List<Aluno> listar() {
		String sql = "SELECT * FROM alunos ORDER BY nome";
		List<Aluno> lista = new ArrayList<>();

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql);
				ResultSet rs = stmt.executeQuery()) {

			while (rs.next()) {
				Aluno aluno = new Aluno();
				aluno.setIdAluno(rs.getInt("id_aluno"));
				aluno.setRa(rs.getString("ra"));
				aluno.setNome(rs.getString("nome"));
				aluno.setEmail(rs.getString("email"));
				aluno.setTelefone(rs.getString("telefone"));
				aluno.setSemestreAtual(rs.getInt("semestre_atual"));
				aluno.setStatusMatricula(rs.getString("status_matricula"));
				Date dt = rs.getDate("data_matricula");
				if (dt != null) {
					aluno.setDataMatricula(dt.toLocalDate());
				}
				aluno.setIdCurso(rs.getInt("id_curso"));
				lista.add(aluno);
			}
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao listar alunos: " + e.getMessage(), e);
		}
		return lista;
	}

	// READ (por ID)
	public Aluno buscarPorId(int id) {
		String sql = "SELECT * FROM alunos WHERE id_aluno = ?";
		Aluno aluno = null;

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, id);

			try (ResultSet rs = stmt.executeQuery()) {
				if (rs.next()) {
					aluno = new Aluno();
					aluno.setIdAluno(rs.getInt("id_aluno"));
					aluno.setRa(rs.getString("ra"));
					aluno.setNome(rs.getString("nome"));
					aluno.setEmail(rs.getString("email"));
					aluno.setSenha(rs.getString("senha"));
					aluno.setTelefone(rs.getString("telefone"));
					aluno.setSemestreAtual(rs.getInt("semestre_atual"));
					aluno.setStatusMatricula(rs.getString("status_matricula"));
					Date dt = rs.getDate("data_matricula");
					if (dt != null) {
						aluno.setDataMatricula(dt.toLocalDate());
					}
					aluno.setIdCurso(rs.getInt("id_curso"));
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao buscar aluno: " + e.getMessage(), e);
		}
		return aluno;
	}

	// UPDATE ALUNO
	public void atualizar(Aluno aluno) {
		String sql = "UPDATE alunos SET ra = ?, nome = ?, email = ?, senha = ?, telefone = ?, "
				   + "semestre_atual = ?, status_matricula = ?, data_matricula = ?, id_curso = ? "
				   + "WHERE id_aluno = ?";

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, aluno.getRa());
			stmt.setString(2, aluno.getNome());
			stmt.setString(3, aluno.getEmail());
			stmt.setString(4, aluno.getSenha());
			stmt.setString(5, aluno.getTelefone());
			stmt.setInt(6, aluno.getSemestreAtual());
			stmt.setString(7, aluno.getStatusMatricula());
			stmt.setDate(8, aluno.getDataMatricula() != null ? Date.valueOf(aluno.getDataMatricula()) : null);
			stmt.setInt(9, aluno.getIdCurso());
			stmt.setInt(10, aluno.getIdAluno());
			stmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao atualizar aluno: " + e.getMessage(), e);
		}
	}

	// DELETE ALUNO
	public void excluir(int id) {
		String sql = "DELETE FROM alunos WHERE id_aluno = ?";

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, id);
			stmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao excluir aluno: " + e.getMessage(), e);
		}
	}
}