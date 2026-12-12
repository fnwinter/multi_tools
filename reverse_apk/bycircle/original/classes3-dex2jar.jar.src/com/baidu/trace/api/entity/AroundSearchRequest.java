package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;

public final class AroundSearchRequest extends CommonRequest {
  private LatLng f;
  
  private double g;
  
  private CoordType h;
  
  public AroundSearchRequest() {
    this.h = CoordType.bd09ll;
  }
  
  public AroundSearchRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.h = CoordType.bd09ll;
  }
  
  public AroundSearchRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType, paramInt2, paramInt3);
    this.h = CoordType.bd09ll;
  }
  
  public AroundSearchRequest(int paramInt1, long paramLong, LatLng paramLatLng, double paramDouble, CoordType paramCoordType1, FilterCondition paramFilterCondition, SortBy paramSortBy, CoordType paramCoordType2, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramSortBy, paramCoordType2, paramInt2, paramInt3);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramLatLng;
    this.g = paramDouble;
    this.h = paramCoordType1;
  }
  
  public AroundSearchRequest(int paramInt1, long paramLong, LatLng paramLatLng, double paramDouble, CoordType paramCoordType1, FilterCondition paramFilterCondition, CoordType paramCoordType2, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType2, paramInt2, paramInt3);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramLatLng;
    this.g = paramDouble;
    this.h = paramCoordType1;
  }
  
  public final LatLng getCenter() {
    return this.f;
  }
  
  public final CoordType getCoordTypeInput() {
    return this.h;
  }
  
  public final double getRadius() {
    return this.g;
  }
  
  public final void setCenter(LatLng paramLatLng) {
    this.f = paramLatLng;
  }
  
  public final void setCoordTypeInput(CoordType paramCoordType) {
    this.h = paramCoordType;
  }
  
  public final void setRadius(double paramDouble) {
    this.g = paramDouble;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("AroundSearchRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", center=").append(this.f);
    stringBuffer.append(", radius=").append(this.g);
    stringBuffer.append(", coordTypeInput=").append(this.h);
    stringBuffer.append(", filterCondition=").append(this.a);
    stringBuffer.append(", sortBy=").append(this.b);
    stringBuffer.append(", coordTypeOutput=").append(this.c);
    stringBuffer.append(", pageIndex=").append(this.d);
    stringBuffer.append(", pageSize=").append(this.e);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\AroundSearchRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */