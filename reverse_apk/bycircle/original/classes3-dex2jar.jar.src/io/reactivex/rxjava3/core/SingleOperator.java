package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface SingleOperator<Downstream, Upstream> {
  SingleObserver<? super Upstream> apply(SingleObserver<? super Downstream> paramSingleObserver) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\SingleOperator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */