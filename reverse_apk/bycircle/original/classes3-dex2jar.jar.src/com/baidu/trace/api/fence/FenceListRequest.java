package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.CoordType;
import java.util.List;

public final class FenceListRequest extends BaseRequest {
  private String a;
  
  private List<Long> b;
  
  private CoordType c;
  
  private FenceType d;
  
  private int e;
  
  private int f;
  
  private FenceListRequest(int paramInt1, long paramLong, String paramString, List<Long> paramList, CoordType paramCoordType, FenceType paramFenceType, int paramInt2, int paramInt3) {
    super(paramInt1, paramLong);
    CoordType coordType = CoordType.bd09ll;
    this.a = paramString;
    this.b = paramList;
    this.c = paramCoordType;
    this.d = paramFenceType;
    this.e = paramInt2;
    this.f = paramInt3;
  }
  
  public static FenceListRequest buildLocalRequest(int paramInt, long paramLong, String paramString, List<Long> paramList) {
    return new FenceListRequest(paramInt, paramLong, paramString, paramList, CoordType.bd09ll, FenceType.local, 0, 0);
  }
  
  public static FenceListRequest buildServerRequest(int paramInt, long paramLong, String paramString, List<Long> paramList, CoordType paramCoordType) {
    return new FenceListRequest(paramInt, paramLong, paramString, paramList, paramCoordType, FenceType.server, 0, 0);
  }
  
  public static FenceListRequest buildServerRequest(int paramInt1, long paramLong, String paramString, List<Long> paramList, CoordType paramCoordType, int paramInt2, int paramInt3) {
    return new FenceListRequest(paramInt1, paramLong, paramString, paramList, paramCoordType, FenceType.server, paramInt2, paramInt3);
  }
  
  public final CoordType getCoordTypeOutput() {
    return this.c;
  }
  
  public final List<Long> getFenceIds() {
    return this.b;
  }
  
  public final FenceType getFenceType() {
    return this.d;
  }
  
  public final String getMonitoredPerson() {
    return this.a;
  }
  
  public final int getPageIndex() {
    return this.e;
  }
  
  public final int getPageSize() {
    return this.f;
  }
  
  public final void setCoordTypeOutput(CoordType paramCoordType) {
    if (FenceType.server == this.d)
      this.c = paramCoordType; 
  }
  
  public final void setFenceIds(List<Long> paramList) {
    this.b = paramList;
  }
  
  public final void setMonitoredPerson(String paramString) {
    this.a = paramString;
  }
  
  public final void setPageIndex(int paramInt) {
    this.e = paramInt;
  }
  
  public final void setPageSize(int paramInt) {
    this.f = paramInt;
  }
  
  public final String toString() {
    int i = this.tag;
    long l = this.serviceId;
    String str = this.a;
    List<Long> list = this.b;
    CoordType coordType = this.c;
    FenceType fenceType = this.d;
    int k = this.e;
    int j = this.f;
    return "FenceListRequest [tag=" + i + ", serviceId=" + l + ", monitoredPerson=" + str + ", fenceIds=" + list + ", coordTypeOutput=" + coordType + ", fenceType=" + fenceType + "pageIndex=" + k + ", pageSize=" + j + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\FenceListRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */