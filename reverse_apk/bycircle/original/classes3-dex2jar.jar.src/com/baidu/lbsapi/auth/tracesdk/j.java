package com.baidu.lbsapi.auth.tracesdk;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;

class j extends Handler {
  final LBSAuthManager a;
  
  j(LBSAuthManager paramLBSAuthManager, Looper paramLooper) {
    super(paramLooper);
  }
  
  public void handleMessage(Message paramMessage) {
    a.a("handleMessage !!");
    String str = paramMessage.getData().getString("listenerKey");
    LBSAuthManagerListener lBSAuthManagerListener = (LBSAuthManagerListener)LBSAuthManager.a().get(str);
    a.a("handleMessage listener = " + lBSAuthManagerListener);
    if (lBSAuthManagerListener != null)
      lBSAuthManagerListener.onAuthResult(paramMessage.what, paramMessage.obj.toString()); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\j.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */