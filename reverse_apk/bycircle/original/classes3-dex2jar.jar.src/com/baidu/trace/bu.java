package com.baidu.trace;

import com.baidu.trace.api.fence.AlarmPoint;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;

public final class bu {
  static final class a extends AlarmPoint {
    public a(LatLng param1LatLng, CoordType param1CoordType, long param1Long, double param1Double) {
      super(param1LatLng, param1CoordType, param1Long, param1Double);
    }
    
    public final boolean equals(Object param1Object) {
      boolean bool2 = false;
      if (param1Object == null)
        return false; 
      boolean bool1 = true;
      if (this == param1Object)
        return true; 
      if (getClass() != param1Object.getClass())
        return false; 
      param1Object = param1Object;
      if (this.c != ((a)param1Object).c)
        bool1 = false; 
      double d1 = this.a.latitude;
      double d3 = this.a.longitude;
      double d4 = ((a)param1Object).a.latitude;
      double d2 = ((a)param1Object).a.longitude;
      if (Double.doubleToLongBits(d1) != Double.doubleToLongBits(d4))
        bool1 = false; 
      if (Double.doubleToLongBits(d3) != Double.doubleToLongBits(d2))
        bool1 = bool2; 
      return bool1;
    }
    
    public final int hashCode() {
      return super.hashCode();
    }
    
    public final String toString() {
      LatLng latLng = this.a;
      CoordType coordType = this.b;
      long l = this.c;
      double d = this.d;
      return "TrackPoint [location=" + latLng + ", coordType=" + coordType + ", locTime=" + l + ", radius=" + d + "]";
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bu.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */