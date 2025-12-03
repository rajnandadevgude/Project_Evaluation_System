package com.project;

public class Project {
    private int id;
    private String project_name;
    private String team_name;
    private String member1;
    private String member2;
    private String member3;
    private String member4;
    private String description;

    // For evaluation
    private boolean evaluated;
    private int totalMarks;

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getProject_name() { return project_name; }
    public void setProject_name(String project_name) { this.project_name = project_name; }

    public String getTeam_name() { return team_name; }
    public void setTeam_name(String team_name) { this.team_name = team_name; }

    public String getMember1() { return member1; }
    public void setMember1(String member1) { this.member1 = member1; }

    public String getMember2() { return member2; }
    public void setMember2(String member2) { this.member2 = member2; }

    public String getMember3() { return member3; }
    public void setMember3(String member3) { this.member3 = member3; }

    public String getMember4() { return member4; }
    public void setMember4(String member4) { this.member4 = member4; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public boolean isEvaluated() { return evaluated; }
    public void setEvaluated(boolean evaluated) { this.evaluated = evaluated; }

    public int getTotalMarks() { return totalMarks; }
    public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }
}
