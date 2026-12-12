package com.baidu.trace.api.entity;

import java.util.List;

public final class SearchResponse extends CommonResponse {
  public SearchResponse() {}
  
  public SearchResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public SearchResponse(int paramInt1, int paramInt2, String paramString, int paramInt3, int paramInt4, List<EntityInfo> paramList) {
    super(paramInt1, paramInt2, paramString, paramInt3, paramInt4, paramList);
  }
  
  public final String toString() {
    int i = this.tag;
    int m = this.status;
    String str = this.message;
    int j = this.a;
    int k = this.b;
    List<EntityInfo> list = this.c;
    return "SearchResponse [tag=" + i + ", status=" + m + ", message=" + str + ", total=" + j + ", size=" + k + ", entities=" + list + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\entity\SearchResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */