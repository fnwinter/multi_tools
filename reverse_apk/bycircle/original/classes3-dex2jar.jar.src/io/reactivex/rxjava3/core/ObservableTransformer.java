package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface ObservableTransformer<Upstream, Downstream> {
  ObservableSource<Downstream> apply(Observable<Upstream> paramObservable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\ObservableTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */