package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import com.baidu.trace.api.track.ClearCacheTrackResponse;
import com.baidu.trace.api.track.OnTrackListener;
import java.util.List;

final class br implements Runnable {
  final ClearCacheTrackResponse a;
  
  final OnTrackListener b;
  
  private Context c;
  
  private List d;
  
  private List e;
  
  private Handler f;
  
  br(Context paramContext, List paramList1, List paramList2, ClearCacheTrackResponse paramClearCacheTrackResponse, Handler paramHandler, OnTrackListener paramOnTrackListener) {}
  
  public final void run() {
    if (!as.a(this.c, this.d, this.e)) {
      this.a.setStatus(14001);
      this.a.setMessage("请求失败");
    } 
    this.f.post(new bs(this));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\br.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */