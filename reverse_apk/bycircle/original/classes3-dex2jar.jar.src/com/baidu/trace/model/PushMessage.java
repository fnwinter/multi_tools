package com.baidu.trace.model;

import com.baidu.trace.api.fence.FenceAlarmPushInfo;

public final class PushMessage {
  private String a;
  
  private FenceAlarmPushInfo b;
  
  public final FenceAlarmPushInfo getFenceAlarmPushInfo() {
    return this.b;
  }
  
  public final String getMessage() {
    return this.a;
  }
  
  public final void setFenceAlarmPushInfo(FenceAlarmPushInfo paramFenceAlarmPushInfo) {
    this.b = paramFenceAlarmPushInfo;
  }
  
  public final void setMessage(String paramString) {
    this.a = paramString;
  }
  
  public final String toString() {
    FenceAlarmPushInfo fenceAlarmPushInfo = this.b;
    return "PushMessage [fenceAlarmPushInfo=" + fenceAlarmPushInfo + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\model\PushMessage.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */