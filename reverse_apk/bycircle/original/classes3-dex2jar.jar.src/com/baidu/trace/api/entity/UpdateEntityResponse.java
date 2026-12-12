package com.baidu.trace.api.entity;

import com.baidu.trace.model.BaseResponse;

public final class UpdateEntityResponse extends BaseResponse {
  public UpdateEntityResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public final String toString() {
    int i = this.tag;
    int j = this.status;
    String str = this.message;
    return "UpdateEntityResponse [tag=" + i + ", status=" + j + ", message=" + str + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\UpdateEntityResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */