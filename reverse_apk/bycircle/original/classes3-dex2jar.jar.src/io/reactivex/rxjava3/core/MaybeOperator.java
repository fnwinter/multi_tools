package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface MaybeOperator<Downstream, Upstream> {
  MaybeObserver<? super Upstream> apply(MaybeObserver<? super Downstream> paramMaybeObserver) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\MaybeOperator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */