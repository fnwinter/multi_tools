package io.reactivex.rxjava3.android;

import android.os.Looper;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.disposables.Disposable;
import java.util.concurrent.atomic.AtomicBoolean;

public abstract class MainThreadDisposable implements Disposable {
  private final AtomicBoolean unsubscribed = new AtomicBoolean();
  
  public static void verifyMainThread() {
    if (Looper.myLooper() == Looper.getMainLooper())
      return; 
    throw new IllegalStateException("Expected to be called on the main thread but was " + Thread.currentThread().getName());
  }
  
  public final void dispose() {
    if (this.unsubscribed.compareAndSet(false, true))
      if (Looper.myLooper() == Looper.getMainLooper()) {
        onDispose();
      } else {
        AndroidSchedulers.mainThread().scheduleDirect(new MainThreadDisposable$$ExternalSyntheticLambda0(this));
      }  
  }
  
  public final boolean isDisposed() {
    return this.unsubscribed.get();
  }
  
  protected abstract void onDispose();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\android\MainThreadDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */