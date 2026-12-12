package com.baidu.trace;

import android.location.GpsStatus;

final class ar implements GpsStatus.Listener {
  private ap a;
  
  ar(ap paramap) {}
  
  public final void onGpsStatusChanged(int paramInt) {
    try {
      GpsStatus gpsStatus = ap.-$$Nest$fgetb(this.a).getGpsStatus(null);
      ap.-$$Nest$ma(this.a, paramInt, gpsStatus);
      return;
    } catch (Exception exception) {
      ap.-$$Nest$fputd(this.a, 1);
      return;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */