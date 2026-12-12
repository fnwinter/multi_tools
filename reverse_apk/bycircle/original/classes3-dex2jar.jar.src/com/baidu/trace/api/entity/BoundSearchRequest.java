package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;

public final class BoundSearchRequest extends CommonRequest {
  private LatLng f;
  
  private LatLng g;
  
  private CoordType h;
  
  public BoundSearchRequest() {
    this.h = CoordType.bd09ll;
  }
  
  public BoundSearchRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.h = CoordType.bd09ll;
  }
  
  public BoundSearchRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType, paramInt2, paramInt3);
    this.h = CoordType.bd09ll;
  }
  
  public BoundSearchRequest(int paramInt1, long paramLong, LatLng paramLatLng1, LatLng paramLatLng2, CoordType paramCoordType1, FilterCondition paramFilterCondition, SortBy paramSortBy, CoordType paramCoordType2, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramSortBy, paramCoordType2, paramInt2, paramInt3);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramLatLng1;
    this.g = paramLatLng2;
    this.h = paramCoordType1;
  }
  
  public BoundSearchRequest(int paramInt1, long paramLong, LatLng paramLatLng1, LatLng paramLatLng2, CoordType paramCoordType1, FilterCondition paramFilterCondition, CoordType paramCoordType2, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType2, paramInt2, paramInt3);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramLatLng1;
    this.g = paramLatLng2;
    this.h = paramCoordType1;
  }
  
  public final CoordType getCoordTypeInput() {
    return this.h;
  }
  
  public final FilterCondition getFilterCondition() {
    return this.a;
  }
  
  public final LatLng getLowerLeft() {
    return this.f;
  }
  
  public final LatLng getUpperRight() {
    return this.g;
  }
  
  public final void setCoordTypeInput(CoordType paramCoordType) {
    this.h = paramCoordType;
  }
  
  public final void setLowerLeft(LatLng paramLatLng) {
    this.f = paramLatLng;
  }
  
  public final void setUpperRight(LatLng paramLatLng) {
    this.g = paramLatLng;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("BoundSearchRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", lowerLeft=").append(this.f);
    stringBuffer.append(", upperRight=").append(this.g);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\BoundSearchRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */