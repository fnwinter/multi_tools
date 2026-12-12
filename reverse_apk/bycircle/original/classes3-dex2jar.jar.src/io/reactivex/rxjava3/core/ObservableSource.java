package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface ObservableSource<T> {
  void subscribe(Observer<? super T> paramObserver);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\ObservableSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */