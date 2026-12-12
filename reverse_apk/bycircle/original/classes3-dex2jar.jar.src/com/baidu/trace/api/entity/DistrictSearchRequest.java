package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;

public final class DistrictSearchRequest extends CommonRequest {
  private String f;
  
  private ReturnType g;
  
  public DistrictSearchRequest() {
    this.g = ReturnType.all;
  }
  
  public DistrictSearchRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, SortBy paramSortBy, CoordType paramCoordType, String paramString, ReturnType paramReturnType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramSortBy, paramCoordType, paramInt2, paramInt3);
    ReturnType returnType = ReturnType.all;
    this.f = paramString;
    this.g = paramReturnType;
  }
  
  public DistrictSearchRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, CoordType paramCoordType, String paramString, ReturnType paramReturnType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType, paramInt2, paramInt3);
    ReturnType returnType = ReturnType.all;
    this.f = paramString;
    this.g = paramReturnType;
  }
  
  public DistrictSearchRequest(int paramInt, long paramLong, String paramString, ReturnType paramReturnType) {
    super(paramInt, paramLong);
    ReturnType returnType = ReturnType.all;
    this.f = paramString;
    this.g = paramReturnType;
  }
  
  public final String getKeyword() {
    return this.f;
  }
  
  public final ReturnType getReturnType() {
    return this.g;
  }
  
  public final void setKeyword(String paramString) {
    this.f = paramString;
  }
  
  public final void setReturnType(ReturnType paramReturnType) {
    this.g = paramReturnType;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("DistrictSearchRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", filterCondition=").append(this.a);
    stringBuffer.append(", sortBy=").append(this.b);
    stringBuffer.append(", coordTypeOutput=").append(this.c);
    stringBuffer.append(", keyword='").append(this.f).append("', returnType=");
    stringBuffer.append(this.g);
    stringBuffer.append(", pageIndex=").append(this.d);
    stringBuffer.append(", pageSize=").append(this.e);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\DistrictSearchRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */