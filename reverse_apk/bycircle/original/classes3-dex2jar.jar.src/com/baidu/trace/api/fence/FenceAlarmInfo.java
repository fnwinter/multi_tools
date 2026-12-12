package com.baidu.trace.api.fence;

public final class FenceAlarmInfo extends FenceAlarmPushInfo {
  public FenceAlarmInfo() {}
  
  public FenceAlarmInfo(long paramLong, String paramString1, String paramString2, MonitoredAction paramMonitoredAction, AlarmPoint paramAlarmPoint1, AlarmPoint paramAlarmPoint2) {
    super(paramLong, paramString1, paramString2, paramMonitoredAction, paramAlarmPoint1, paramAlarmPoint2);
  }
  
  public final String toString() {
    long l = this.a;
    String str2 = this.b;
    String str1 = this.c;
    MonitoredAction monitoredAction = this.d;
    AlarmPoint alarmPoint1 = this.e;
    AlarmPoint alarmPoint2 = this.f;
    return "FenceAlarmInfo [fenceId=" + l + ", fenceName=" + str2 + ", monitoredPerson=" + str1 + ", monitoredAction=" + monitoredAction + ", currentPoint=" + alarmPoint1 + ", prePoint=" + alarmPoint2 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\FenceAlarmInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */