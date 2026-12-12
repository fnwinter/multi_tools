package com.baidu.trace.api.fence;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import java.util.List;

public final class PolylineFence extends Fence {
  private List<LatLng> f;
  
  private int g;
  
  private CoordType h;
  
  private PolylineFence(long paramLong, String paramString1, FenceType paramFenceType, String paramString2, List<LatLng> paramList, int paramInt1, int paramInt2, CoordType paramCoordType) {
    super(paramLong, paramString1, paramString2, paramInt2, paramFenceType);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramList;
    this.g = paramInt1;
    this.h = paramCoordType;
  }
  
  public static PolylineFence buildServerFence(long paramLong, String paramString1, String paramString2, List<LatLng> paramList, int paramInt1, int paramInt2, CoordType paramCoordType) {
    return new PolylineFence(paramLong, paramString1, FenceType.server, paramString2, paramList, paramInt1, paramInt2, paramCoordType);
  }
  
  public final CoordType getCoordType() {
    return this.h;
  }
  
  public final int getOffset() {
    return this.g;
  }
  
  public final List<LatLng> getVertexes() {
    return this.f;
  }
  
  public final void setCoordType(CoordType paramCoordType) {
    this.h = paramCoordType;
  }
  
  public final void setOffset(int paramInt) {
    this.g = paramInt;
  }
  
  public final void setVertexes(List<LatLng> paramList) {
    this.f = paramList;
  }
  
  public final String toString() {
    long l = this.a;
    String str2 = this.b;
    FenceType fenceType = this.e;
    String str1 = this.c;
    List<LatLng> list = this.f;
    int j = this.g;
    int i = this.d;
    CoordType coordType = this.h;
    return "PolylineFence [fenceId=" + l + ", fenceName=" + str2 + ", fenceType=" + fenceType + ", monitoredPerson=" + str1 + ", vertexes=" + list + ", offset=" + j + ", denoise=" + i + ", coordType=" + coordType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\PolylineFence.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */