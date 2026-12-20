package br.com.universidade.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import br.com.universidade.factory.ConnectionFactory;
import br.com.universidade.model.Usuario;

public class UsuarioDAO {

	// LOGIN / AUTENTICAÇÃO DO PROFESSOR NO PORTAL
	public Usuario autenticar(String email, String senha) {
		String sql = "SELECT * FROM usuarios WHERE email = ? AND senha = ? AND ativo = 1";
		Usuario usuario = null;

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, email);
			stmt.setString(2, senha);

			try (ResultSet rs = stmt.executeQuery()) {
				if (rs.next()) {
					usuario = new Usuario();
					usuario.setIdUsuario(rs.getInt("id_usuario"));
					usuario.setNome(rs.getString("nome"));
					usuario.setEmail(rs.getString("email"));
					usuario.setTitulacao(rs.getString("titulacao"));
					usuario.setNivelAcesso(rs.getString("nivel_acesso"));
					usuario.setAtivo(rs.getBoolean("ativo"));
					Timestamp ts = rs.getTimestamp("data_cadastro");
					if (ts != null) {
						usuario.setDataCadastro(ts.toLocalDateTime());
					}
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao autenticar usuário: " + e.getMessage(), e);
		}
		return usuario;
	}

	// CREATE USUARIO
	public void cadastrar(Usuario usuario) {
		String sql = "INSERT INTO usuarios (nome, email, senha, titulacao, nivel_acesso, ativo) VALUES (?, ?, ?, ?, ?, ?)";

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, usuario.getNome());
			stmt.setString(2, usuario.getEmail());
			stmt.setString(3, usuario.getSenha());
			stmt.setString(4, usuario.getTitulacao());
			stmt.setString(5, usuario.getNivelAcesso() != null ? usuario.getNivelAcesso() : "professor");
			stmt.setBoolean(6, usuario.isAtivo());
			stmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao cadastrar usuário: " + e.getMessage(), e);
		}
	}

	// READ USUARIOS
	public List<Usuario> listar() {
		String sql = "SELECT * FROM usuarios ORDER BY nome";
		List<Usuario> lista = new ArrayList<>();

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql);
				ResultSet rs = stmt.executeQuery()) {

			while (rs.next()) {
				Usuario usuario = new Usuario();
				usuario.setIdUsuario(rs.getInt("id_usuario"));
				usuario.setNome(rs.getString("nome"));
				usuario.setEmail(rs.getString("email"));
				usuario.setTitulacao(rs.getString("titulacao"));
				usuario.setNivelAcesso(rs.getString("nivel_acesso"));
				usuario.setAtivo(rs.getBoolean("ativo"));
				Timestamp ts = rs.getTimestamp("data_cadastro");
				if (ts != null) {
					usuario.setDataCadastro(ts.toLocalDateTime());
				}
				lista.add(usuario);
			}
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao listar usuários: " + e.getMessage(), e);
		}
		return lista;
	}

	// READ (por ID)
	public Usuario buscarPorId(int id) {
		String sql = "SELECT * FROM usuarios WHERE id_usuario = ?";
		Usuario usuario = null;

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, id);

			try (ResultSet rs = stmt.executeQuery()) {
				if (rs.next()) {
					usuario = new Usuario();
					usuario.setIdUsuario(rs.getInt("id_usuario"));
					usuario.setNome(rs.getString("nome"));
					usuario.setEmail(rs.getString("email"));
					usuario.setSenha(rs.getString("senha"));
					usuario.setTitulacao(rs.getString("titulacao"));
					usuario.setNivelAcesso(rs.getString("nivel_acesso"));
					usuario.setAtivo(rs.getBoolean("ativo"));
					Timestamp ts = rs.getTimestamp("data_cadastro");
					if (ts != null) {
						usuario.setDataCadastro(ts.toLocalDateTime());
					}
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao buscar usuário: " + e.getMessage(), e);
		}
		return usuario;
	}

	// UPDATE USUARIO
	public void atualizar(Usuario usuario) {
		String sql = "UPDATE usuarios SET nome = ?, email = ?, senha = ?, titulacao = ?, nivel_acesso = ?, ativo = ? WHERE id_usuario = ?";

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setString(1, usuario.getNome());
			stmt.setString(2, usuario.getEmail());
			stmt.setString(3, usuario.getSenha());
			stmt.setString(4, usuario.getTitulacao());
			stmt.setString(5, usuario.getNivelAcesso());
			stmt.setBoolean(6, usuario.isAtivo());
			stmt.setInt(7, usuario.getIdUsuario());
			stmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao atualizar usuário: " + e.getMessage(), e);
		}
	}

	// DELETE USUARIO
	public void excluir(int id) {
		String sql = "DELETE FROM usuarios WHERE id_usuario = ?";

		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {

			stmt.setInt(1, id);
			stmt.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException("Erro ao excluir usuário: " + e.getMessage(), e);
		}
	}
}