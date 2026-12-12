package com.baidu.trace.api.fence;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public class ListMonitoredPersonResponse extends BaseResponse {
  private int a;
  
  private int b;
  
  private List<String> c;
  
  private FenceType d;
  
  public ListMonitoredPersonResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, List<String> paramList, FenceType paramFenceType) {
    super(paramInt1, paramInt2, paramString);
    this.a = paramInt3;
    this.b = paramInt4;
    this.c = paramList;
    this.d = paramFenceType;
  }
  
  public ListMonitoredPersonResponse(int paramInt1, int paramInt2, String paramString, FenceType paramFenceType) {
    super(paramInt1, paramInt2, paramString);
    this.a = this.a;
    this.d = paramFenceType;
  }
  
  public FenceType getFenceType() {
    return this.d;
  }
  
  public List<String> getMonitoredPerson() {
    return this.c;
  }
  
  public int getPageSize() {
    return this.b;
  }
  
  public int getTotalSize() {
    return this.a;
  }
  
  public void setFenceType(FenceType paramFenceType) {
    this.d = paramFenceType;
  }
  
  public void setMonitoredPerson(List<String> paramList) {
    this.c = paramList;
  }
  
  public void setPageSize(int paramInt) {
    this.b = paramInt;
  }
  
  public void setTotalSize(int paramInt) {
    this.a = paramInt;
  }
  
  public String toString() {
    int k = this.tag;
    int m = this.status;
    String str2 = this.message;
    int i = this.a;
    int j = this.b;
    FenceType fenceType = this.d;
    List<String> list = this.c;
    if (list == null || list.isEmpty()) {
      String str = "null";
      return "ListMonitoredPersonResponse [tag = " + k + ", status = " + m + ", message = " + str2 + ", totalSize = " + i + ", pageSize = " + j + ", fenceType = " + fenceType + ", monitoredPerson = " + str + "]";
    } 
    String str1 = this.c.toString();
    return "ListMonitoredPersonResponse [tag = " + k + ", status = " + m + ", message = " + str2 + ", totalSize = " + i + ", pageSize = " + j + ", fenceType = " + fenceType + ", monitoredPerson = " + str1 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\fence\ListMonitoredPersonResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */