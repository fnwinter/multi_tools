package com.baidu.trace;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;

final class bb implements Runnable {
  private am a;
  
  private long b;
  
  private az c;
  
  bb(az paramaz, am paramam, long paramLong) {}
  
  public final void run() {
    LatLng latLng = new LatLng(this.a.i / 600000.0D, this.a.h / 600000.0D);
    az.-$$Nest$ma(this.c, latLng, this.b, CoordType.wgs84, this.a.d);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bb.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */