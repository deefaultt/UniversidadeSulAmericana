package br.com.universidade.model;

import java.time.LocalDateTime;

public class Evento {
	
	private int idEvento;
	private String titulo; 
	private String descricao; 
	private LocalDateTime dataEvento; 
	private String localEvento; 
	private String palestrante; 
	private int vagas;
	private int idCurso; 
	
	public int getIdEvento()
	{
		return idEvento;
	}
	
	public String getTitulo()
	{
		return titulo;
	}
	
	public String getDescricao()
	{
		return descricao; 
	}
	
	public LocalDateTime getDataEvento()
	{
		return dataEvento;
	}
	
	public String getLocalEvento()
	{
		return localEvento;
	}
	
	public String getPalestrante()
	{
		return palestrante;
	}
	
	public int getVagas()
	{
		return vagas;
	}
	
	public int getIdCurso()
	{
		return idCurso;
	}
	
	public void setIdEvento(int idEvento)
	{
		this.idEvento = idEvento;
	}
	
	public void setTitulo(String titulo)
	{
		this.titulo = titulo;
	}
	
	public void setDescricao(String descricao)
	{
		this.descricao = descricao;
	}
	
	public void setDataEvento(LocalDateTime dataEvento)
	{
		this.dataEvento = dataEvento;
	}
	
	public void setLocalEvento(String localEvento)
	{
		this.localEvento = localEvento;
	}
	
	public void setPalestrante(String palestrante)
	{
		this.palestrante = palestrante;
	}
	
	public void setVagas(int vagas)
	{
		this.vagas = vagas;
	}
	
	public void setIdCurso(int idCurso)
	{
		this.idCurso = idCurso;
	}
	
	
}
