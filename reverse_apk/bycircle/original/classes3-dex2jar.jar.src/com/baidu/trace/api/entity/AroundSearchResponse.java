package com.baidu.trace.api.entity;

import java.util.List;

public final class AroundSearchResponse extends CommonResponse {
  public AroundSearchResponse() {}
  
  public AroundSearchResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public AroundSearchResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, List<EntityInfo> paramList) {
    super(paramInt1, paramInt2, paramString, paramInt3, paramInt4, paramList);
  }
  
  public final String toString() {
    int i = this.tag;
    int m = this.status;
    String str = this.message;
    int k = this.a;
    int j = this.b;
    List<EntityInfo> list = this.c;
    return "AroundSearchResponse [tag=" + i + ", status=" + m + ", message=" + str + ", total=" + k + ", size=" + j + ", entities=" + list + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\AroundSearchResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */