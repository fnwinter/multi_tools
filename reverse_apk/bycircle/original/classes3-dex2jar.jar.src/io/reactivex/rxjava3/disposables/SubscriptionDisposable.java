package io.reactivex.rxjava3.disposables;

import org.reactivestreams.Subscription;

final class SubscriptionDisposable extends ReferenceDisposable<Subscription> {
  private static final long serialVersionUID = -707001650852963139L;
  
  SubscriptionDisposable(Subscription paramSubscription) {
    super(paramSubscription);
  }
  
  protected void onDisposed(Subscription paramSubscription) {
    paramSubscription.cancel();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\SubscriptionDisposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */