package io.reactivex.rxjava3.core;

import org.reactivestreams.Publisher;

@FunctionalInterface
public interface FlowableTransformer<Upstream, Downstream> {
  Publisher<Downstream> apply(Flowable<Upstream> paramFlowable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\FlowableTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */