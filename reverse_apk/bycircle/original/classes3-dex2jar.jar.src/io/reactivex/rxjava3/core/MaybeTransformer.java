package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface MaybeTransformer<Upstream, Downstream> {
  MaybeSource<Downstream> apply(Maybe<Upstream> paramMaybe);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\MaybeTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */