package com.baidu.trace;

import com.baidu.lbsapi.auth.tracesdk.LBSAuthManagerListener;

final class e implements LBSAuthManagerListener {
  public final void onAuthResult(int paramInt, String paramString) {
    if (paramInt == 0)
      av.a(paramString); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\e.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */