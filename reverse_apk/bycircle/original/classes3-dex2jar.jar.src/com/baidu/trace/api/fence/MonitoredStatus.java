package com.baidu.trace.api.fence;

public enum MonitoredStatus {
  in, out, unknown;
  
  private static final MonitoredStatus[] a;
  
  static {
    MonitoredStatus monitoredStatus3 = new MonitoredStatus("unknown", 0);
    unknown = monitoredStatus3;
    MonitoredStatus monitoredStatus1 = new MonitoredStatus("in", 1);
    in = monitoredStatus1;
    MonitoredStatus monitoredStatus2 = new MonitoredStatus("out", 2);
    out = monitoredStatus2;
    a = new MonitoredStatus[] { monitoredStatus3, monitoredStatus1, monitoredStatus2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\MonitoredStatus.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */