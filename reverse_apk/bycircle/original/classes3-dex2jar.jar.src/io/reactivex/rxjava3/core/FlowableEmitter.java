package io.reactivex.rxjava3.core;

import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Cancellable;

public interface FlowableEmitter<T> extends Emitter<T> {
  boolean isCancelled();
  
  long requested();
  
  FlowableEmitter<T> serialize();
  
  void setCancellable(Cancellable paramCancellable);
  
  void setDisposable(Disposable paramDisposable);
  
  boolean tryOnError(Throwable paramThrowable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\FlowableEmitter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */