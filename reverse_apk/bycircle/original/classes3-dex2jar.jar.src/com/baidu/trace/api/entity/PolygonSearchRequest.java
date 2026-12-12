package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import java.util.List;

public final class PolygonSearchRequest extends CommonRequest {
  private List<LatLng> f;
  
  private CoordType g;
  
  public PolygonSearchRequest() {
    this.g = CoordType.bd09ll;
  }
  
  public PolygonSearchRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, SortBy paramSortBy, CoordType paramCoordType1, List<LatLng> paramList, CoordType paramCoordType2, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramSortBy, paramCoordType1, paramInt2, paramInt3);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramList;
    this.g = paramCoordType2;
  }
  
  public PolygonSearchRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, CoordType paramCoordType1, List<LatLng> paramList, CoordType paramCoordType2, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType1, paramInt2, paramInt3);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramList;
    this.g = paramCoordType2;
  }
  
  public PolygonSearchRequest(int paramInt, long paramLong, List<LatLng> paramList, CoordType paramCoordType) {
    super(paramInt, paramLong);
    CoordType coordType = CoordType.bd09ll;
    this.f = paramList;
    this.g = paramCoordType;
  }
  
  public final CoordType getCoordTypeInput() {
    return this.g;
  }
  
  public final List<LatLng> getVertexes() {
    return this.f;
  }
  
  public final void setCoordTypeInput(CoordType paramCoordType) {
    this.g = paramCoordType;
  }
  
  public final void setVertexes(List<LatLng> paramList) {
    this.f = paramList;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("PolygonSearchRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", vertexes=").append(this.f);
    stringBuffer.append(", coordTypeInput=").append(this.g);
    stringBuffer.append(", filterCondition=").append(this.a);
    stringBuffer.append(", sortBy=").append(this.b);
    stringBuffer.append(", coordTypeOutput=").append(this.c);
    stringBuffer.append(", pageIndex=").append(this.d);
    stringBuffer.append(", pageSize=").append(this.e);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\PolygonSearchRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */