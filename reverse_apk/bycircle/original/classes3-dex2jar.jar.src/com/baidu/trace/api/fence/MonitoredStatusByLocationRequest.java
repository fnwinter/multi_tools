package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import java.util.List;

public final class MonitoredStatusByLocationRequest extends BaseRequest {
  private String a;
  
  private List<Long> b;
  
  private LatLng c;
  
  private CoordType d;
  
  private FenceType e;
  
  private int f;
  
  private int g;
  
  private MonitoredStatusByLocationRequest(int paramInt, long paramLong, String paramString, List<Long> paramList, LatLng paramLatLng, CoordType paramCoordType, FenceType paramFenceType) {
    super(paramInt, paramLong);
    this.a = paramString;
    this.b = paramList;
    this.c = paramLatLng;
    this.d = paramCoordType;
    this.e = paramFenceType;
  }
  
  public static MonitoredStatusByLocationRequest buildLocalRequest(int paramInt, long paramLong, String paramString, List<Long> paramList, LatLng paramLatLng, CoordType paramCoordType) {
    return new MonitoredStatusByLocationRequest(paramInt, paramLong, paramString, paramList, paramLatLng, paramCoordType, FenceType.local);
  }
  
  public static MonitoredStatusByLocationRequest buildServerRequest(int paramInt, long paramLong, String paramString, List<Long> paramList, LatLng paramLatLng, CoordType paramCoordType) {
    return new MonitoredStatusByLocationRequest(paramInt, paramLong, paramString, paramList, paramLatLng, paramCoordType, FenceType.server);
  }
  
  public static MonitoredStatusByLocationRequest buildServerRequest(int paramInt1, long paramLong, String paramString, List<Long> paramList, LatLng paramLatLng, CoordType paramCoordType, int paramInt2, int paramInt3) {
    MonitoredStatusByLocationRequest monitoredStatusByLocationRequest = new MonitoredStatusByLocationRequest(paramInt1, paramLong, paramString, paramList, paramLatLng, paramCoordType, FenceType.server);
    monitoredStatusByLocationRequest.setPageIndex(paramInt2);
    monitoredStatusByLocationRequest.setPageSize(paramInt3);
    return monitoredStatusByLocationRequest;
  }
  
  public final CoordType getCoordType() {
    return this.d;
  }
  
  public final List<Long> getFenceIds() {
    return this.b;
  }
  
  public final FenceType getFenceType() {
    return this.e;
  }
  
  public final LatLng getLatLng() {
    return this.c;
  }
  
  public final String getMonitoredPerson() {
    return this.a;
  }
  
  public final int getPageIndex() {
    return this.f;
  }
  
  public final int getPageSize() {
    return this.g;
  }
  
  public final void setCoordType(CoordType paramCoordType) {
    this.d = paramCoordType;
  }
  
  public final void setFenceIds(List<Long> paramList) {
    this.b = paramList;
  }
  
  public final void setLatLng(LatLng paramLatLng) {
    this.c = paramLatLng;
  }
  
  public final void setMonitoredPerson(String paramString) {
    this.a = paramString;
  }
  
  public final void setPageIndex(int paramInt) {
    this.f = paramInt;
  }
  
  public final void setPageSize(int paramInt) {
    this.g = paramInt;
  }
  
  public final String toString() {
    if (FenceType.local == this.e) {
      int m = this.tag;
      long l1 = this.serviceId;
      List<Long> list1 = this.b;
      LatLng latLng1 = this.c;
      CoordType coordType1 = this.d;
      FenceType fenceType1 = this.e;
      return "MonitoredStatusByLocationRequest [tag=" + m + ", serviceId=" + l1 + ", fenceIds=" + list1 + ", latLng=" + latLng1 + ", coordType=" + coordType1 + ", fenceType=" + fenceType1 + "]";
    } 
    int j = this.tag;
    long l = this.serviceId;
    String str = this.a;
    List<Long> list = this.b;
    LatLng latLng = this.c;
    CoordType coordType = this.d;
    FenceType fenceType = this.e;
    int k = this.f;
    int i = this.g;
    return "MonitoredStatusByLocationRequest [tag=" + j + ", serviceId=" + l + ", monitoredPerson=" + str + ", fenceIds=" + list + ", latLng=" + latLng + ", coordType=" + coordType + ", fenceType=" + fenceType + ", pageIndex = " + k + ", pageSize = " + i + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\MonitoredStatusByLocationRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */