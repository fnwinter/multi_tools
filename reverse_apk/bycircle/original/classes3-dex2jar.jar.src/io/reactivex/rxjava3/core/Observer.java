package io.reactivex.rxjava3.core;

import io.reactivex.rxjava3.disposables.Disposable;

public interface Observer<T> {
  void onComplete();
  
  void onError(Throwable paramThrowable);
  
  void onNext(T paramT);
  
  void onSubscribe(Disposable paramDisposable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Observer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */