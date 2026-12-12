package com.baidu.trace.api.fence;

public enum MonitoredAction {
  enter, exit;
  
  private static final MonitoredAction[] a;
  
  static {
    MonitoredAction monitoredAction2 = new MonitoredAction("enter", 0);
    enter = monitoredAction2;
    MonitoredAction monitoredAction1 = new MonitoredAction("exit", 1);
    exit = monitoredAction1;
    a = new MonitoredAction[] { monitoredAction2, monitoredAction1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\MonitoredAction.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */