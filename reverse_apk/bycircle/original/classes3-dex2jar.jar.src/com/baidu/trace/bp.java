package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import com.baidu.trace.api.track.CacheTrackInfo;
import com.baidu.trace.api.track.OnTrackListener;
import com.baidu.trace.api.track.QueryCacheTrackRequest;
import com.baidu.trace.api.track.QueryCacheTrackResponse;
import java.util.ArrayList;

final class bp implements Runnable {
  final QueryCacheTrackResponse a;
  
  final OnTrackListener b;
  
  private Context c;
  
  private QueryCacheTrackRequest d;
  
  private Handler e;
  
  bp(Context paramContext, QueryCacheTrackRequest paramQueryCacheTrackRequest, QueryCacheTrackResponse paramQueryCacheTrackResponse, Handler paramHandler, OnTrackListener paramOnTrackListener) {}
  
  public final void run() {
    ArrayList<CacheTrackInfo> arrayList = new ArrayList();
    if (!as.a(this.c, this.d, arrayList)) {
      this.a.setStatus(14001);
      this.a.setMessage("请求失败");
    } 
    this.a.setResult(arrayList);
    this.e.post(new bq(this));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bp.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */