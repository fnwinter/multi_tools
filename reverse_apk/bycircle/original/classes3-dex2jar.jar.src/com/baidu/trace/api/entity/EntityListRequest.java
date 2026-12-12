package com.baidu.trace.api.entity;

import com.baidu.trace.model.CoordType;

public final class EntityListRequest extends CommonRequest {
  private CoordType f = CoordType.bd09ll;
  
  public EntityListRequest() {}
  
  public EntityListRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public EntityListRequest(int paramInt1, long paramLong, FilterCondition paramFilterCondition, CoordType paramCoordType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong, paramFilterCondition, paramCoordType, paramInt2, paramInt3);
  }
  
  public final CoordType getCoordTypeOutput() {
    return this.f;
  }
  
  public final void setCoordTypeOutput(CoordType paramCoordType) {
    this.f = paramCoordType;
  }
  
  public final String toString() {
    int k = this.tag;
    long l = this.serviceId;
    CoordType coordType = this.f;
    FilterCondition filterCondition = this.a;
    int i = this.d;
    int j = this.e;
    return "EntityListRequest [tag=" + k + ", serviceId=" + l + ", coordTypeOutput=" + coordType + ", filterCondition=" + filterCondition + ", pageIndex=" + i + ", pageSize=" + j + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\EntityListRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */