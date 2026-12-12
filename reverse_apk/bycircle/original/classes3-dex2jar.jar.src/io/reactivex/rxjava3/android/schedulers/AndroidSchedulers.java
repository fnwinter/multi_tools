package io.reactivex.rxjava3.android.schedulers;

import android.os.Handler;
import android.os.Looper;
import io.reactivex.rxjava3.android.plugins.RxAndroidPlugins;
import io.reactivex.rxjava3.core.Scheduler;

public final class AndroidSchedulers {
  private static final Scheduler MAIN_THREAD = RxAndroidPlugins.initMainThreadScheduler(new AndroidSchedulers$$ExternalSyntheticLambda0());
  
  private AndroidSchedulers() {
    throw new AssertionError("No instances.");
  }
  
  public static Scheduler from(Looper paramLooper) {
    return from(paramLooper, true);
  }
  
  public static Scheduler from(Looper paramLooper, boolean paramBoolean) {
    if (paramLooper != null)
      return new HandlerScheduler(new Handler(paramLooper), paramBoolean); 
    throw new NullPointerException("looper == null");
  }
  
  public static Scheduler mainThread() {
    return RxAndroidPlugins.onMainThreadScheduler(MAIN_THREAD);
  }
  
  private static final class MainHolder {
    static final Scheduler DEFAULT = new HandlerScheduler(new Handler(Looper.getMainLooper()), true);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\android\schedulers\AndroidSchedulers.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */