package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseRequest;
import java.util.List;

public final class DeleteFenceRequest extends BaseRequest {
  private String a;
  
  private List<Long> b;
  
  private FenceType c;
  
  private DeleteFenceRequest(int paramInt, long paramLong, String paramString, List<Long> paramList, FenceType paramFenceType) {
    super(paramInt, paramLong);
    this.a = paramString;
    this.b = paramList;
    this.c = paramFenceType;
  }
  
  public static DeleteFenceRequest buildLocalRequest(int paramInt, long paramLong, String paramString, List<Long> paramList) {
    return new DeleteFenceRequest(paramInt, paramLong, paramString, paramList, FenceType.local);
  }
  
  public static DeleteFenceRequest buildServerRequest(int paramInt, long paramLong, String paramString, List<Long> paramList) {
    return new DeleteFenceRequest(paramInt, paramLong, paramString, paramList, FenceType.server);
  }
  
  public final List<Long> getFenceIds() {
    return this.b;
  }
  
  public final FenceType getFenceType() {
    return this.c;
  }
  
  public final String getMonitoredPerson() {
    return this.a;
  }
  
  public final void setFenceIds(List<Long> paramList) {
    this.b = paramList;
  }
  
  public final void setMonitoredPerson(String paramString) {
    this.a = paramString;
  }
  
  public final String toString() {
    int i = this.tag;
    long l = this.serviceId;
    String str = this.a;
    List<Long> list = this.b;
    FenceType fenceType = this.c;
    return "DeleteFenceRequest [tag=" + i + ", serviceId=" + l + ", monitoredPerson=" + str + ", fenceIds=" + list + ", fenceType=" + fenceType + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\DeleteFenceRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */