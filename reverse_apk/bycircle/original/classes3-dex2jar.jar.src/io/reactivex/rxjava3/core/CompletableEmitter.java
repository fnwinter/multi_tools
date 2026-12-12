package io.reactivex.rxjava3.core;

import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Cancellable;

public interface CompletableEmitter {
  boolean isDisposed();
  
  void onComplete();
  
  void onError(Throwable paramThrowable);
  
  void setCancellable(Cancellable paramCancellable);
  
  void setDisposable(Disposable paramDisposable);
  
  boolean tryOnError(Throwable paramThrowable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\CompletableEmitter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */