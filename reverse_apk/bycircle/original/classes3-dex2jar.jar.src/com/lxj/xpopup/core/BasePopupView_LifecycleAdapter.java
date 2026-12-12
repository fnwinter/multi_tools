package com.lxj.xpopup.core;

import androidx.lifecycle.GeneratedAdapter;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.MethodCallsLogger;

public class BasePopupView_LifecycleAdapter implements GeneratedAdapter {
  final BasePopupView mReceiver;
  
  BasePopupView_LifecycleAdapter(BasePopupView paramBasePopupView) {
    this.mReceiver = paramBasePopupView;
  }
  
  public void callMethods(LifecycleOwner paramLifecycleOwner, Lifecycle.Event paramEvent, boolean paramBoolean, MethodCallsLogger paramMethodCallsLogger) {
    boolean bool;
    if (paramMethodCallsLogger != null) {
      bool = true;
    } else {
      bool = false;
    } 
    if (paramBoolean)
      return; 
    if (paramEvent == Lifecycle.Event.ON_DESTROY && (!bool || paramMethodCallsLogger.approveCall("onDestroy", 1)))
      this.mReceiver.onDestroy(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\BasePopupView_LifecycleAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */