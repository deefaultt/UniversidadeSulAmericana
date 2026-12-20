package br.com.universidade.model;

public class Curso {
	
	private int idCurso; 
	private int duracaoSemestres;
	private int idArea;
	private double mensalidade;
	private String modalidade;
	private String nome;
	private String descricao; 
	
	public int getIdCurso()
	{
		return idCurso;
	}
	
	public int getDuracaoSemestres()
	{
		return duracaoSemestres; 
	}
	
	public int getIdArea()
	{
		return idArea;
	}
	
	public double getMensalidade()
	{
		return mensalidade;
	}
	
	public String getModalidade()
	{
		return modalidade;
	}
	
	public String getNome()
	{
		return nome;
	}
	
	public String getDescricao()
	{
		return descricao; 
	}
	
	public void setIdCurso(int idCurso)
	{
		this.idCurso = idCurso;
	}
	
	public void setDuracaoSemestres(int duracaoSemestres)
	{
		this.duracaoSemestres = duracaoSemestres;
	}
	
	public void setIdArea(int idArea)
	{
		this.idArea = idArea;
	}
	
	public void setMensalidade(double mensalidade)
	{
		this.mensalidade = mensalidade;
	}
	
	public void setModalidade(String modalidade)
	{
		this.modalidade = modalidade;
	}
	
	public void setNome(String nome)
	{
		this.nome = nome;
	}
	
	public void setDescricao(String descricao)
	{
		this.descricao = descricao;
	}

	
}
