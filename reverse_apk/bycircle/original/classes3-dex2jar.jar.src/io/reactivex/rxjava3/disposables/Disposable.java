package io.reactivex.rxjava3.disposables;

import io.reactivex.rxjava3.functions.Action;
import io.reactivex.rxjava3.internal.disposables.EmptyDisposable;
import io.reactivex.rxjava3.internal.functions.Functions;
import java.util.Objects;
import java.util.concurrent.Future;
import org.reactivestreams.Subscription;

public interface Disposable {
  static Disposable disposed() {
    return (Disposable)EmptyDisposable.INSTANCE;
  }
  
  static Disposable empty() {
    return fromRunnable(Functions.EMPTY_RUNNABLE);
  }
  
  static Disposable fromAction(Action paramAction) {
    Objects.requireNonNull(paramAction, "action is null");
    return new ActionDisposable(paramAction);
  }
  
  static Disposable fromAutoCloseable(AutoCloseable paramAutoCloseable) {
    Objects.requireNonNull(paramAutoCloseable, "autoCloseable is null");
    return new AutoCloseableDisposable(paramAutoCloseable);
  }
  
  static Disposable fromFuture(Future<?> paramFuture) {
    Objects.requireNonNull(paramFuture, "future is null");
    return fromFuture(paramFuture, true);
  }
  
  static Disposable fromFuture(Future<?> paramFuture, boolean paramBoolean) {
    Objects.requireNonNull(paramFuture, "future is null");
    return new FutureDisposable(paramFuture, paramBoolean);
  }
  
  static Disposable fromRunnable(Runnable paramRunnable) {
    Objects.requireNonNull(paramRunnable, "run is null");
    return new RunnableDisposable(paramRunnable);
  }
  
  static Disposable fromSubscription(Subscription paramSubscription) {
    Objects.requireNonNull(paramSubscription, "subscription is null");
    return new SubscriptionDisposable(paramSubscription);
  }
  
  static AutoCloseable toAutoCloseable(Disposable paramDisposable) {
    Objects.requireNonNull(paramDisposable, "disposable is null");
    paramDisposable.getClass();
    return new Disposable$$ExternalSyntheticLambda0(paramDisposable);
  }
  
  void dispose();
  
  boolean isDisposed();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\disposables\Disposable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */