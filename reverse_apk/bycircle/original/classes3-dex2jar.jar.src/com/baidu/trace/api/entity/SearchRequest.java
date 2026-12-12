package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;

public final class SearchRequest extends CommonRequest {
  private String f;
  
  public SearchRequest() {}
  
  public SearchRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public SearchRequest(int paramInt1, long paramLong, String paramString, FilterCondition paramFilterCondition, SortBy paramSortBy, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramSortBy, paramCoordType, paramInt2, paramInt3);
    this.f = paramString;
  }
  
  public SearchRequest(int paramInt1, long paramLong, String paramString, FilterCondition paramFilterCondition, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType, paramInt2, paramInt3);
    this.f = paramString;
  }
  
  public final String getKeyword() {
    return this.f;
  }
  
  public final void setKeyword(String paramString) {
    this.f = paramString;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("SearchRequest{tag='");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId='").append(this.serviceId);
    stringBuffer.append(", keyword='").append(this.f).append("', filterCondition=");
    stringBuffer.append(this.a);
    stringBuffer.append(", sortBy=").append(this.b);
    stringBuffer.append(", coordTypeOutput=").append(this.c);
    stringBuffer.append(", pageIndex=").append(this.d);
    stringBuffer.append(", pageSize=").append(this.e);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\SearchRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */