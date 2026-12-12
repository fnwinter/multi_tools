package com.blankj.utilcode.util;

import android.app.Activity;
import android.app.Application;
import android.util.Log;
import androidx.lifecycle.Lifecycle;

public final class Utils {
  private static Application sApp;
  
  private Utils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static Application getApp() {
    Application application = sApp;
    if (application != null)
      return application; 
    init(UtilsBridge.getApplicationByReflect());
    if (sApp != null) {
      Log.i("Utils", UtilsBridge.getCurrentProcessName() + " reflect app success.");
      return sApp;
    } 
    throw new NullPointerException("reflect failed.");
  }
  
  public static void init(Application paramApplication) {
    if (paramApplication == null) {
      Log.e("Utils", "app is null.");
      return;
    } 
    Application application = sApp;
    if (application == null) {
      sApp = paramApplication;
      UtilsBridge.init(paramApplication);
      UtilsBridge.preLoad();
      return;
    } 
    if (application.equals(paramApplication))
      return; 
    UtilsBridge.unInit(sApp);
    sApp = paramApplication;
    UtilsBridge.init(paramApplication);
  }
  
  public static class ActivityLifecycleCallbacks {
    public void onActivityCreated(Activity param1Activity) {}
    
    public void onActivityDestroyed(Activity param1Activity) {}
    
    public void onActivityPaused(Activity param1Activity) {}
    
    public void onActivityResumed(Activity param1Activity) {}
    
    public void onActivityStarted(Activity param1Activity) {}
    
    public void onActivityStopped(Activity param1Activity) {}
    
    public void onLifecycleChanged(Activity param1Activity, Lifecycle.Event param1Event) {}
  }
  
  public static interface Consumer<T> {
    void accept(T param1T);
  }
  
  public static interface Func1<Ret, Par> {
    Ret call(Par param1Par);
  }
  
  public static interface OnAppStatusChangedListener {
    void onBackground(Activity param1Activity);
    
    void onForeground(Activity param1Activity);
  }
  
  public static interface Supplier<T> {
    T get();
  }
  
  public static abstract class Task<Result> extends ThreadUtils.SimpleTask<Result> {
    private Utils.Consumer<Result> mConsumer;
    
    public Task(Utils.Consumer<Result> param1Consumer) {
      this.mConsumer = param1Consumer;
    }
    
    public void onSuccess(Result param1Result) {
      Utils.Consumer<Result> consumer = this.mConsumer;
      if (consumer != null)
        consumer.accept(param1Result); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\Utils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */