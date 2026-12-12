package com.baidu.trace;

import android.location.GnssStatus;

final class aq extends GnssStatus.Callback {
  private ap a;
  
  aq(ap paramap) {}
  
  public final void onFirstFix(int paramInt) {
    super.onFirstFix(paramInt);
  }
  
  public final void onSatelliteStatusChanged(GnssStatus paramGnssStatus) {
    super.onSatelliteStatusChanged(paramGnssStatus);
    if (paramGnssStatus == null)
      return; 
    int i = paramGnssStatus.getSatelliteCount();
    ap ap1 = this.a;
    byte b = 0;
    ap.-$$Nest$fputd(ap1, 0);
    while (b < i) {
      if (paramGnssStatus.usedInFix(b)) {
        ap1 = this.a;
        ap.-$$Nest$fputd(ap1, ap.-$$Nest$fgetd(ap1) + 1);
      } 
      b++;
    } 
  }
  
  public final void onStarted() {
    super.onStarted();
  }
  
  public final void onStopped() {
    super.onStopped();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\aq.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */