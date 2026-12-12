package io.reactivex.rxjava3.disposables;

import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicReference;

final class FutureDisposable extends AtomicReference<Future<?>> implements Disposable {
  private static final long serialVersionUID = 6545242830671168775L;
  
  private final boolean allowInterrupt;
  
  FutureDisposable(Future<?> paramFuture, boolean paramBoolean) {
    super(paramFuture);
    this.allowInterrupt = paramBoolean;
  }
  
  public void dispose() {
    Future<?> future = getAndSet(null);
    if (future != null)
      future.cancel(this.allowInterrupt); 
  }
  
  public boolean isDisposed() {
    Future<?> future = get();
    return (future == null || future.isDone());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\FutureDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */