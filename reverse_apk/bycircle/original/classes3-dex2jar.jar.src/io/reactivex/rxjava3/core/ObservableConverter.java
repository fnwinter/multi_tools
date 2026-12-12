package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface ObservableConverter<T, R> {
  R apply(Observable<T> paramObservable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\ObservableConverter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */