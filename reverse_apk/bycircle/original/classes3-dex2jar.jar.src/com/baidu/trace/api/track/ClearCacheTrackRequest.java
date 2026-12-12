package com.baidu.trace.api.track;

import com.baidu.trace.model.BaseRequest;
import java.util.List;

public final class ClearCacheTrackRequest extends BaseRequest {
  private List<String> a;
  
  private List<CacheTrackInfo> b;
  
  public ClearCacheTrackRequest() {
    this.a = null;
    this.b = null;
  }
  
  public ClearCacheTrackRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
    this.a = null;
    this.b = null;
  }
  
  public ClearCacheTrackRequest(int paramInt, long paramLong, List<String> paramList) {
    super(paramInt, paramLong);
    this.b = null;
    this.a = paramList;
  }
  
  public final List<CacheTrackInfo> getCacheTrackInfos() {
    return this.b;
  }
  
  public final List<String> getEntityNames() {
    return this.a;
  }
  
  public final void setCacheTrackInfos(List<CacheTrackInfo> paramList) {
    this.b = paramList;
  }
  
  public final void setEntityNames(List<String> paramList) {
    this.a = paramList;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("ClearCacheTrackRequest{tag=");
    stringBuffer.append(this.tag);
    stringBuffer.append(", serviceId=").append(this.serviceId);
    stringBuffer.append(", entityNames=").append(this.a);
    stringBuffer.append(", cacheTrackInfos=").append(this.b);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\track\ClearCacheTrackRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */