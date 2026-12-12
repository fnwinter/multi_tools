package com.baidu.trace.api.entity;

import com.baidu.trace.model.BaseRequest;

public final class DeleteEntityRequest extends BaseRequest {
  private String a;
  
  public DeleteEntityRequest() {}
  
  public DeleteEntityRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public DeleteEntityRequest(int paramInt, long paramLong, String paramString) {
    super(paramInt, paramLong);
    this.a = paramString;
  }
  
  public final String getEntityName() {
    return this.a;
  }
  
  public final void setEntityName(String paramString) {
    this.a = paramString;
  }
  
  public final String toString() {
    int i = this.tag;
    long l = this.serviceId;
    String str = this.a;
    return "DeleteEntityRequest [tag=" + i + ", serviceId=" + l + ", entityName=" + str + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\DeleteEntityRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */