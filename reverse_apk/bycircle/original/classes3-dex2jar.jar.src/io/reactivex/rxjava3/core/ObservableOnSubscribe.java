package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface ObservableOnSubscribe<T> {
  void subscribe(ObservableEmitter<T> paramObservableEmitter) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\ObservableOnSubscribe.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */