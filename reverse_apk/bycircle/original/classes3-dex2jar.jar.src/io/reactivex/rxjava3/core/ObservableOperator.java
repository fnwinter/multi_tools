package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface ObservableOperator<Downstream, Upstream> {
  Observer<? super Upstream> apply(Observer<? super Downstream> paramObserver) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\ObservableOperator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */