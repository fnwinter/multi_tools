package io.reactivex.rxjava3.disposables;

import io.reactivex.rxjava3.internal.disposables.DisposableHelper;
import java.util.concurrent.atomic.AtomicReference;

public final class SerialDisposable implements Disposable {
  final AtomicReference<Disposable> resource = new AtomicReference<>();
  
  public SerialDisposable() {}
  
  public SerialDisposable(Disposable paramDisposable) {}
  
  public void dispose() {
    DisposableHelper.dispose(this.resource);
  }
  
  public Disposable get() {
    Disposable disposable2 = this.resource.get();
    Disposable disposable1 = disposable2;
    if (disposable2 == DisposableHelper.DISPOSED)
      disposable1 = Disposable.disposed(); 
    return disposable1;
  }
  
  public boolean isDisposed() {
    return DisposableHelper.isDisposed(this.resource.get());
  }
  
  public boolean replace(Disposable paramDisposable) {
    return DisposableHelper.replace(this.resource, paramDisposable);
  }
  
  public boolean set(Disposable paramDisposable) {
    return DisposableHelper.set(this.resource, paramDisposable);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\SerialDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */