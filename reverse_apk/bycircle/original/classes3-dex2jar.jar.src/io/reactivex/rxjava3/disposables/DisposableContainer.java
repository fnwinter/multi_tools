package io.reactivex.rxjava3.disposables;

public interface DisposableContainer {
  boolean add(Disposable paramDisposable);
  
  boolean delete(Disposable paramDisposable);
  
  boolean remove(Disposable paramDisposable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\DisposableContainer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */