package io.reactivex.rxjava3.disposables;

import java.util.Objects;
import java.util.concurrent.atomic.AtomicReference;

abstract class ReferenceDisposable<T> extends AtomicReference<T> implements Disposable {
  private static final long serialVersionUID = 6537757548749041217L;
  
  ReferenceDisposable(T paramT) {
    super(Objects.requireNonNull(paramT, "value is null"));
  }
  
  public final void dispose() {
    if (get() != null) {
      T t = getAndSet(null);
      if (t != null)
        onDisposed(t); 
    } 
  }
  
  public final boolean isDisposed() {
    boolean bool;
    if (get() == null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected abstract void onDisposed(T paramT);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\ReferenceDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */