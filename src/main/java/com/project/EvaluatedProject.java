package com.project;

public class EvaluatedProject {

    private int id;
    private String projectName;
    private String teamName;

    private int problemIdentification;
    private int innovation;
    private int technicalFeasibility;
    private int productDesign;
    private int sustainabilityImpact;
    private int marketViability;
    private int presentation;
    private int teamwork;

    private int totalMarks;
    private String remarks;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getProjectName() { return projectName; }
    public void setProjectName(String projectName) { this.projectName = projectName; }

    public String getTeamName() { return teamName; }
    public void setTeamName(String teamName) { this.teamName = teamName; }

    public int getProblemIdentification() { return problemIdentification; }
    public void setProblemIdentification(int v) { this.problemIdentification = v; }

    public int getInnovation() { return innovation; }
    public void setInnovation(int innovation) { this.innovation = innovation; }

    public int getTechnicalFeasibility() { return technicalFeasibility; }
    public void setTechnicalFeasibility(int v) { this.technicalFeasibility = v; }

    public int getProductDesign() { return productDesign; }
    public void setProductDesign(int v) { this.productDesign = v; }

    public int getSustainabilityImpact() { return sustainabilityImpact; }
    public void setSustainabilityImpact(int v) { this.sustainabilityImpact = v; }

    public int getMarketViability() { return marketViability; }
    public void setMarketViability(int v) { this.marketViability = v; }

    public int getPresentation() { return presentation; }
    public void setPresentation(int v) { this.presentation = v; }

    public int getTeamwork() { return teamwork; }
    public void setTeamwork(int v) { this.teamwork = v; }

    public int getTotalMarks() { return totalMarks; }
    public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }

    public String getRemarks() { return remarks; }
    public void setRemarks(String remarks) { this.remarks = remarks; }
}
