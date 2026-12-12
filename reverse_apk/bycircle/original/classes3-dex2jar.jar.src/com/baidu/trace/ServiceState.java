package com.baidu.trace;

public enum ServiceState {
  LOGGING, LOGOUTING, NOT_START, STARTED;
  
  private static final ServiceState[] b;
  
  private final int a;
  
  static {
    ServiceState serviceState1 = new ServiceState("NOT_START", 0, 0);
    NOT_START = serviceState1;
    ServiceState serviceState3 = new ServiceState("LOGGING", 1, 1);
    LOGGING = serviceState3;
    ServiceState serviceState4 = new ServiceState("STARTED", 2, 2);
    STARTED = serviceState4;
    ServiceState serviceState2 = new ServiceState("LOGOUTING", 3, 3);
    LOGOUTING = serviceState2;
    b = new ServiceState[] { serviceState1, serviceState3, serviceState4, serviceState2 };
  }
  
  ServiceState(int paramInt1) {
    this.a = paramInt1;
  }
  
  public static ServiceState fromValue(int paramInt) {
    for (ServiceState serviceState : values()) {
      if (serviceState.a == paramInt)
        return serviceState; 
    } 
    throw new IllegalArgumentException("No enum constant with value " + paramInt);
  }
  
  public final int getValue() {
    return this.a;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ServiceState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */