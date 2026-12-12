package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface SingleConverter<T, R> {
  R apply(Single<T> paramSingle);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\SingleConverter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */