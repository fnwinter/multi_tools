package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseResponse;
import java.util.List;

public final class QueryCacheTrackResponse extends BaseResponse {
  private List<CacheTrackInfo> a;
  
  public QueryCacheTrackResponse() {}
  
  public QueryCacheTrackResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public final List<CacheTrackInfo> getResult() {
    return this.a;
  }
  
  public final void setResult(List<CacheTrackInfo> paramList) {
    this.a = paramList;
  }
  
  public final String toString() {
    int i = this.tag;
    int j = this.status;
    String str = this.message;
    List<CacheTrackInfo> list = this.a;
    return "QueryCacheTrackResponse [tag=" + i + ", status=" + j + ", message=" + str + ", result=" + list + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\QueryCacheTrackResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */