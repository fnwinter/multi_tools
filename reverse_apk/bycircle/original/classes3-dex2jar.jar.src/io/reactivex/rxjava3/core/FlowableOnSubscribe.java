package io.reactivex.rxjava3.core;

@FunctionalInterface
public interface FlowableOnSubscribe<T> {
  void subscribe(FlowableEmitter<T> paramFlowableEmitter) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\FlowableOnSubscribe.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */