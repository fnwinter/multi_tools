package com.youth.banner.util;

import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.OnLifecycleEvent;

public class BannerLifecycleObserverAdapter implements LifecycleObserver {
  private final LifecycleOwner mLifecycleOwner;
  
  private final BannerLifecycleObserver mObserver;
  
  public BannerLifecycleObserverAdapter(LifecycleOwner paramLifecycleOwner, BannerLifecycleObserver paramBannerLifecycleObserver) {
    this.mLifecycleOwner = paramLifecycleOwner;
    this.mObserver = paramBannerLifecycleObserver;
  }
  
  @OnLifecycleEvent(Lifecycle.Event.ON_DESTROY)
  public void onDestroy() {
    LogUtils.i("onDestroy");
    this.mObserver.onDestroy(this.mLifecycleOwner);
  }
  
  @OnLifecycleEvent(Lifecycle.Event.ON_START)
  public void onStart() {
    LogUtils.i("onStart");
    this.mObserver.onStart(this.mLifecycleOwner);
  }
  
  @OnLifecycleEvent(Lifecycle.Event.ON_STOP)
  public void onStop() {
    LogUtils.i("onStop");
    this.mObserver.onStop(this.mLifecycleOwner);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banne\\util\BannerLifecycleObserverAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */