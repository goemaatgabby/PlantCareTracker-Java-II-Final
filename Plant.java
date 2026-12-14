package com.planttracker;

import java.io.Serializable;

/** A single plant's care information. */
public class Plant implements Serializable {
    private final String name;
    private final int wateringDays;
    private final String sunlight;

    public Plant(String name, int wateringDays, String sunlight) {
        this.name = name;
        this.wateringDays = wateringDays;
        this.sunlight = sunlight;
    }

    public String getName() { return name; }
    public int getWateringDays() { return wateringDays; }
    public String getSunlight() { return sunlight; }
}
