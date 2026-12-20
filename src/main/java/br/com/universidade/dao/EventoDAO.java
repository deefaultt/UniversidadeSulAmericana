package br.com.universidade.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import br.com.universidade.factory.ConnectionFactory;
import br.com.universidade.model.Evento;

public class EventoDAO {

    // CREATE - Inserir novo evento
    public void cadastrar(Evento evento) {
        String sql = "INSERT INTO eventos (titulo, descricao, data_evento, local_evento, palestrante, vagas, id_curso) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, evento.getTitulo());
            stmt.setString(2, evento.getDescricao());
            stmt.setTimestamp(3, evento.getDataEvento() != null ? Timestamp.valueOf(evento.getDataEvento()) : null);
            stmt.setString(4, evento.getLocalEvento());
            stmt.setString(5, evento.getPalestrante());
            stmt.setInt(6, evento.getVagas());

            if (evento.getIdCurso() > 0) {
                stmt.setInt(7, evento.getIdCurso());
            } else {
                stmt.setNull(7, Types.INTEGER);
            }

            stmt.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao cadastrar evento: " + e.getMessage(), e);
        }
    }

    // READ - Listar todos os eventos
    public List<Evento> listar() {
        String sql = "SELECT * FROM eventos ORDER BY data_evento";
        List<Evento> lista = new ArrayList<>();

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                Evento evento = new Evento();
                evento.setIdEvento(rs.getInt("id_evento"));
                evento.setTitulo(rs.getString("titulo"));
                evento.setDescricao(rs.getString("descricao"));

                Timestamp ts = rs.getTimestamp("data_evento");
                if (ts != null) {
                    evento.setDataEvento(ts.toLocalDateTime());
                }

                evento.setLocalEvento(rs.getString("local_evento"));
                evento.setPalestrante(rs.getString("palestrante"));
                evento.setVagas(rs.getInt("vagas"));
                evento.setIdCurso(rs.getInt("id_curso"));
                lista.add(evento);
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao listar eventos: " + e.getMessage(), e);
        }
        return lista;
    }

    // READ (por ID) - Buscar um evento específico para edição
    public Evento buscarPorId(int id) {
        String sql = "SELECT * FROM eventos WHERE id_evento = ?";
        Evento evento = null;

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    evento = new Evento();
                    evento.setIdEvento(rs.getInt("id_evento"));
                    evento.setTitulo(rs.getString("titulo"));
                    evento.setDescricao(rs.getString("descricao"));

                    Timestamp ts = rs.getTimestamp("data_evento");
                    if (ts != null) {
                        evento.setDataEvento(ts.toLocalDateTime());
                    }

                    evento.setLocalEvento(rs.getString("local_evento"));
                    evento.setPalestrante(rs.getString("palestrante"));
                    evento.setVagas(rs.getInt("vagas"));
                    evento.setIdCurso(rs.getInt("id_curso"));
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao buscar evento: " + e.getMessage(), e);
        }
        return evento;
    }

    // UPDATE - Atualizar evento existente
    public void atualizar(Evento evento) {
        String sql = "UPDATE eventos SET titulo = ?, descricao = ?, data_evento = ?, "
                   + "local_evento = ?, palestrante = ?, vagas = ?, id_curso = ? WHERE id_evento = ?";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, evento.getTitulo());
            stmt.setString(2, evento.getDescricao());
            stmt.setTimestamp(3, evento.getDataEvento() != null ? Timestamp.valueOf(evento.getDataEvento()) : null);
            stmt.setString(4, evento.getLocalEvento());
            stmt.setString(5, evento.getPalestrante());
            stmt.setInt(6, evento.getVagas());

            if (evento.getIdCurso() > 0) {
                stmt.setInt(7, evento.getIdCurso());
            } else {
                stmt.setNull(7, Types.INTEGER);
            }

            stmt.setInt(8, evento.getIdEvento());
            stmt.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao atualizar evento: " + e.getMessage(), e);
        }
    }

    // DELETE - Excluir evento pelo ID
    public void excluir(int id) {
        String sql = "DELETE FROM eventos WHERE id_evento = ?";

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            stmt.executeUpdate();

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao excluir evento: " + e.getMessage(), e);
        }
    }
}