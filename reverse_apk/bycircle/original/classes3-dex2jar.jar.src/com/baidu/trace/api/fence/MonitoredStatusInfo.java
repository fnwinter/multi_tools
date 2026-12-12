package com.baidu.trace.api.fence;

public final class MonitoredStatusInfo {
  private long a;
  
  private MonitoredStatus b;
  
  public MonitoredStatusInfo() {
    this.b = MonitoredStatus.unknown;
  }
  
  public MonitoredStatusInfo(long paramLong, MonitoredStatus paramMonitoredStatus) {
    MonitoredStatus monitoredStatus = MonitoredStatus.unknown;
    this.a = paramLong;
    this.b = paramMonitoredStatus;
  }
  
  public final long getFenceId() {
    return this.a;
  }
  
  public final MonitoredStatus getMonitoredStatus() {
    return this.b;
  }
  
  public final void setFenceId(long paramLong) {
    this.a = paramLong;
  }
  
  public final void setMonitoredStatus(MonitoredStatus paramMonitoredStatus) {
    this.b = paramMonitoredStatus;
  }
  
  public final String toString() {
    long l = this.a;
    MonitoredStatus monitoredStatus = this.b;
    return "MonitoredStatusInfo [fenceId=" + l + ", monitoredStatus=" + monitoredStatus + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\MonitoredStatusInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */