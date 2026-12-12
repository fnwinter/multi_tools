package com.baidu.trace;

import com.baidu.trace.api.entity.OnEntityListener;
import com.baidu.trace.b.g;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.TraceLocation;

final class ba extends OnEntityListener {
  private az a;
  
  ba(az paramaz) {}
  
  public final void onReceiveLocation(TraceLocation paramTraceLocation) {
    if (paramTraceLocation.getStatus() != 0)
      return; 
    if (Math.abs(paramTraceLocation.getLongitude()) >= 0.1D && Math.abs(paramTraceLocation.getLatitude()) >= 0.1D && Math.abs(paramTraceLocation.getRadius()) >= 0.1D) {
      LatLng latLng = new LatLng(paramTraceLocation.getLatitude(), paramTraceLocation.getLongitude());
      long l = g.c(paramTraceLocation.getTime());
      if (l <= 0L)
        l = g.b(); 
      az.-$$Nest$ma(this.a, latLng, l, CoordType.bd09ll, paramTraceLocation.getRadius());
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ba.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */