package com.project;

public class Evaluation {

    private int projectId;
    private int problemIdentification;
    private int innovation;
    private int technicalFeasibility;
    private int productDesign;
    private int sustainabilityImpact;
    private int marketViability;
    private int presentation;
    private int teamwork;
    private int totalMarks;

    // Empty constructor
    public Evaluation() {}

    // Full constructor
    public Evaluation(int projectId, int problemIdentification, int innovation, int technicalFeasibility,
                      int productDesign, int sustainabilityImpact, int marketViability,
                      int presentation, int teamwork) {
        this.projectId = projectId;
        this.problemIdentification = problemIdentification;
        this.innovation = innovation;
        this.technicalFeasibility = technicalFeasibility;
        this.productDesign = productDesign;
        this.sustainabilityImpact = sustainabilityImpact;
        this.marketViability = marketViability;
        this.presentation = presentation;
        this.teamwork = teamwork;
        this.totalMarks = problemIdentification + innovation + technicalFeasibility +
                          productDesign + sustainabilityImpact + marketViability +
                          presentation + teamwork;
    }

    // Getters
    public int getProjectId() { return projectId; }
    public int getProblemIdentification() { return problemIdentification; }
    public int getInnovation() { return innovation; }
    public int getTechnicalFeasibility() { return technicalFeasibility; }
    public int getProductDesign() { return productDesign; }
    public int getSustainabilityImpact() { return sustainabilityImpact; }
    public int getMarketViability() { return marketViability; }
    public int getPresentation() { return presentation; }
    public int getTeamwork() { return teamwork; }
    public int getTotalMarks() { return totalMarks; }

    // Setters
    public void setProjectId(int projectId) { this.projectId = projectId; }
    public void setProblemIdentification(int problemIdentification) { this.problemIdentification = problemIdentification; }
    public void setInnovation(int innovation) { this.innovation = innovation; }
    public void setTechnicalFeasibility(int technicalFeasibility) { this.technicalFeasibility = technicalFeasibility; }
    public void setProductDesign(int productDesign) { this.productDesign = productDesign; }
    public void setSustainabilityImpact(int sustainabilityImpact) { this.sustainabilityImpact = sustainabilityImpact; }
    public void setMarketViability(int marketViability) { this.marketViability = marketViability; }
    public void setPresentation(int presentation) { this.presentation = presentation; }
    public void setTeamwork(int teamwork) { this.teamwork = teamwork; }
    public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }
}
