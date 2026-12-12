package com.baidu.trace.model;

public enum TransportMode {
  auto, driving, riding, walking;
  
  private static final TransportMode[] a;
  
  static {
    TransportMode transportMode2 = new TransportMode("driving", 0);
    driving = transportMode2;
    TransportMode transportMode3 = new TransportMode("riding", 1);
    riding = transportMode3;
    TransportMode transportMode1 = new TransportMode("walking", 2);
    walking = transportMode1;
    TransportMode transportMode4 = new TransportMode("auto", 3);
    auto = transportMode4;
    a = new TransportMode[] { transportMode2, transportMode3, transportMode1, transportMode4 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\TransportMode.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */