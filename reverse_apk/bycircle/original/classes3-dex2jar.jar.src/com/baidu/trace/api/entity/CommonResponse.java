package com.baidu.trace.api.entity;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public class CommonResponse extends BaseResponse {
  protected int a;
  
  protected int b;
  
  protected List<EntityInfo> c;
  
  public CommonResponse() {}
  
  public CommonResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public CommonResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, List<EntityInfo> paramList) {
    super(paramInt1, paramInt2, paramString);
    this.a = paramInt3;
    this.b = paramInt4;
    this.c = paramList;
  }
  
  public List<EntityInfo> getEntities() {
    return this.c;
  }
  
  public int getSize() {
    return this.b;
  }
  
  public int getTotal() {
    return this.a;
  }
  
  public void setEntities(List<EntityInfo> paramList) {
    this.c = paramList;
  }
  
  public void setSize(int paramInt) {
    this.b = paramInt;
  }
  
  public void setTotal(int paramInt) {
    this.a = paramInt;
  }
  
  public String toString() {
    int j = this.tag;
    int i = this.status;
    String str = this.message;
    int k = this.a;
    int m = this.b;
    List<EntityInfo> list = this.c;
    return "CommonResponse [tag=" + j + ", status=" + i + ", message=" + str + ", total=" + k + ", size=" + m + ", entities=" + list + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\CommonResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */