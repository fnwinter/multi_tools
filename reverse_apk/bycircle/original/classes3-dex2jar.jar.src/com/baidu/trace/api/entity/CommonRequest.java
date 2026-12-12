package com.baidu.trace.api.entity;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;

public class CommonRequest extends BaseRequest {
  protected FilterCondition a;
  
  protected SortBy b;
  
  protected CoordType c;
  
  protected int d;
  
  protected int e;
  
  public CommonRequest() {
    this.c = CoordType.bd09ll;
    this.d = 1;
    this.e = 100;
  }
  
  public CommonRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.c = CoordType.bd09ll;
    this.d = 1;
    this.e = 100;
  }
  
  public CommonRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, SortBy paramSortBy, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong);
    CoordType coordType = CoordType.bd09ll;
    this.a = paramFilterCondition;
    this.b = paramSortBy;
    this.c = paramCoordType;
    this.d = paramInt2;
    this.e = paramInt3;
  }
  
  public CommonRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong);
    CoordType coordType = CoordType.bd09ll;
    this.a = paramFilterCondition;
    this.c = paramCoordType;
    this.d = paramInt2;
    this.e = paramInt3;
  }
  
  public CoordType getCoordTypeOutput() {
    return this.c;
  }
  
  public FilterCondition getFilterCondition() {
    return this.a;
  }
  
  public int getPageIndex() {
    return this.d;
  }
  
  public int getPageSize() {
    return this.e;
  }
  
  public SortBy getSortBy() {
    return this.b;
  }
  
  public void setCoordTypeOutput(CoordType paramCoordType) {
    this.c = paramCoordType;
  }
  
  public void setFilterCondition(FilterCondition paramFilterCondition) {
    this.a = paramFilterCondition;
  }
  
  public void setPageIndex(int paramInt) {
    this.d = paramInt;
  }
  
  public void setPageSize(int paramInt) {
    this.e = paramInt;
  }
  
  public void setSortBy(SortBy paramSortBy) {
    this.b = paramSortBy;
  }
  
  public String toString() {
    StringBuffer stringBuffer = new StringBuffer("CommonRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", filterCondition=").append(this.a);
    stringBuffer.append(", sortBy=").append(this.b);
    stringBuffer.append(", coordTypeOutput=").append(this.c);
    stringBuffer.append(", pageIndex=").append(this.d);
    stringBuffer.append(", pageSize=").append(this.e);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\CommonRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */