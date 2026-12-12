package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseResponse;

public final class ClearCacheTrackResponse extends BaseResponse {
  public ClearCacheTrackResponse() {}
  
  public ClearCacheTrackResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public ClearCacheTrackResponse(int paramInt, String paramString) {
    super(paramInt, paramString);
  }
  
  public final String toString() {
    int j = this.tag;
    int i = this.status;
    String str = this.message;
    return "ClearCacheTrackResponse [tag=" + j + ", status=" + i + ", message=" + str + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\ClearCacheTrackResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */