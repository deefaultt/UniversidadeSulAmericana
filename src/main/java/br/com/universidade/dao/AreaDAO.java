package br.com.universidade.dao;

import java.sql.Connection;
import java.sql.PreparedStatement; 
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List; 

import br.com.universidade.factory.ConnectionFactory;
import br.com.universidade.model.Area;

public class AreaDAO {
	
	// CREATE AREA 
	public void cadastrar(Area area)
	{
		String sql = "INSERT INTO areas (nome) VALUES (?)";
		
		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql))
		{
			stmt.setString(1, area.getNome());
			stmt.executeUpdate();
		}
		catch (SQLException e)
		{
			throw new RuntimeException("Erro ao cadastrar área: " + e.getMessage(), e);
		}
				
	}
	
	// READ AREA 
	public List<Area> listar() 
	{
		String sql = "SELECT * FROM areas ORDER BY nome";
		List<Area> lista = new ArrayList<>();
		
		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql);
				ResultSet rs = stmt.executeQuery())
		{
			while (rs.next())
			{
				Area area = new Area();
				area.setIdArea(rs.getInt("id_area"));
				area.setNome(rs.getString("nome"));
				lista.add(area);
			}
		} 
		catch (SQLException e)
		{
			throw new RuntimeException("Erro ao listar áreas: " + e.getMessage(), e);
		}
		return lista;
	}
	
	// READ (por ID)
	public Area buscarPorId (int id)
	{
        String sql = "SELECT * FROM areas WHERE id_area = ?";
        Area area = null;

        try (Connection conn = ConnectionFactory.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    area = new Area();
                    area.setIdArea(rs.getInt("id_area"));
                    area.setNome(rs.getString("nome"));
                }
            }

        } catch (SQLException e) {
            throw new RuntimeException("Erro ao buscar área: " + e.getMessage(), e);
        }
        return area;
    }

	// Update - Atualizar alguma área 
	public void atualizar(Area area)
	{
		String sql = "UPDATE areas SET nome = ? WHERE id_area = ?";
		
		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql))
		{
			stmt.setString(1, area.getNome());
			stmt.setInt(2, area.getIdArea());
			stmt.executeUpdate();
		}
		catch (SQLException e)
		{
			throw new RuntimeException("Erro ao atualizar área: " + e.getMessage(), e);
		}
	}
	
	public void excluir(int id)
	{
		String sql = "DELETE FROM areas WHERE id_area = ?";
		
		try (Connection conn = ConnectionFactory.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql))
		{
			stmt.setInt(1, id);
			stmt.executeUpdate();
		}
		catch (SQLException e)
		{
			throw new RuntimeException("Erro ao excluir área: " + e.getMessage(), e);
		}
	}
	
	
}
