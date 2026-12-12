package com.baidu.trace.api.entity;

import java.util.List;

public final class BoundSearchResponse extends CommonResponse {
  public BoundSearchResponse() {}
  
  public BoundSearchResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public BoundSearchResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, List<EntityInfo> paramList) {
    super(paramInt1, paramInt2, paramString, paramInt3, paramInt4, paramList);
  }
  
  public final String toString() {
    int k = this.tag;
    int j = this.status;
    String str = this.message;
    int m = this.a;
    int i = this.b;
    List<EntityInfo> list = this.c;
    return "BoundSearchResponse [tag=" + k + ", status=" + j + ", message=" + str + ", total=" + m + ", size=" + i + ", entities=" + list + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\BoundSearchResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */