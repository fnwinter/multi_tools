package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface MaybeOnSubscribe<T> {
  void subscribe(MaybeEmitter<T> paramMaybeEmitter) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\MaybeOnSubscribe.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */