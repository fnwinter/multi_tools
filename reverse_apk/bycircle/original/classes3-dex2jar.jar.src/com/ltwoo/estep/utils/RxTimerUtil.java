package com.ltwoo.estep.utils;

import android.util.Log;
import io.reactivex.rxjava3.android.schedulers.AndroidSchedulers;
import io.reactivex.rxjava3.core.Observable;
import io.reactivex.rxjava3.core.Observer;
import io.reactivex.rxjava3.disposables.Disposable;
import java.util.concurrent.TimeUnit;

public class RxTimerUtil {
  private static Disposable mDisposable;
  
  public static void cancel() {
    Disposable disposable = mDisposable;
    if (disposable != null && !disposable.isDisposed()) {
      mDisposable.dispose();
      Log.e("mDisposable", "====Timer cancelled======");
    } 
  }
  
  public static void cancel(String paramString) {
    Disposable disposable = mDisposable;
    if (disposable != null && !disposable.isDisposed()) {
      mDisposable.dispose();
      Log.e("mDisposable", "====Timer cancelled======" + paramString);
    } 
  }
  
  public static void interval(long paramLong, final IRxNext next) {
    Observable.interval(paramLong, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Observer<Long>() {
          final RxTimerUtil.IRxNext val$next;
          
          public void onComplete() {}
          
          public void onError(Throwable param1Throwable) {}
          
          public void onNext(Long param1Long) {
            RxTimerUtil.IRxNext iRxNext = next;
            if (iRxNext != null)
              iRxNext.doNext(); 
          }
          
          public void onSubscribe(Disposable param1Disposable) {
            RxTimerUtil.-$$Nest$sfputmDisposable(param1Disposable);
          }
        });
  }
  
  public static void timer(long paramLong, final IRxNext next) {
    Observable.timer(paramLong, TimeUnit.MILLISECONDS).observeOn(AndroidSchedulers.mainThread()).subscribe(new Observer<Long>() {
          final RxTimerUtil.IRxNext val$next;
          
          public void onComplete() {
            RxTimerUtil.cancel();
          }
          
          public void onError(Throwable param1Throwable) {
            RxTimerUtil.cancel();
          }
          
          public void onNext(Long param1Long) {
            RxTimerUtil.IRxNext iRxNext = next;
            if (iRxNext != null)
              iRxNext.doNext(); 
          }
          
          public void onSubscribe(Disposable param1Disposable) {
            RxTimerUtil.-$$Nest$sfputmDisposable(param1Disposable);
          }
        });
  }
  
  public static interface IRxNext {
    void doNext();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\RxTimerUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */