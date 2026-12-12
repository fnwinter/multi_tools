package com.baidu.trace.model;

public enum LocationMode {
  Battery_Saving, Device_Sensors, High_Accuracy;
  
  private static final LocationMode[] a;
  
  static {
    LocationMode locationMode3 = new LocationMode("High_Accuracy", 0);
    High_Accuracy = locationMode3;
    LocationMode locationMode2 = new LocationMode("Battery_Saving", 1);
    Battery_Saving = locationMode2;
    LocationMode locationMode1 = new LocationMode("Device_Sensors", 2);
    Device_Sensors = locationMode1;
    a = new LocationMode[] { locationMode3, locationMode2, locationMode1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\LocationMode.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */