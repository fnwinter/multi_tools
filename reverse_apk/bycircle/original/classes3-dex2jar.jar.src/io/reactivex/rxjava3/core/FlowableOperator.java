package io.reactivex.rxjava3.core;

import org.reactivestreams.Subscriber;

@FunctionalInterface
public interface FlowableOperator<Downstream, Upstream> {
  Subscriber<? super Upstream> apply(Subscriber<? super Downstream> paramSubscriber) throws Throwable;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\FlowableOperator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */