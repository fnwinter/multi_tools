package io.reactivex.rxjava3.core;

public interface Emitter<T> {
  void onComplete();
  
  void onError(Throwable paramThrowable);
  
  void onNext(T paramT);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Emitter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */