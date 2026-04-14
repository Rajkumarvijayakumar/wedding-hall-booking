package com.owner;

public class Hall {

    private int id;
    private String location;
    private int sittingCapacity;
    private int diningCapacity;
    private String status;
    private String hallImage;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public int getSittingCapacity() { return sittingCapacity; }
    public void setSittingCapacity(int sittingCapacity) { this.sittingCapacity = sittingCapacity; }

    public int getDiningCapacity() { return diningCapacity; }
    public void setDiningCapacity(int diningCapacity) { this.diningCapacity = diningCapacity; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getHallImage() { return hallImage; }
    public void setHallImage(String hallImage) { this.hallImage = hallImage; }
}