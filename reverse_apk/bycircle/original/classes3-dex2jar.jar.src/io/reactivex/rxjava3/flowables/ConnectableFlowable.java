package io.reactivex.rxjava3.flowables;

import io.reactivex.rxjava3.annotations.BackpressureKind;
import io.reactivex.rxjava3.annotations.BackpressureSupport;
import io.reactivex.rxjava3.annotations.CheckReturnValue;
import io.reactivex.rxjava3.annotations.SchedulerSupport;
import io.reactivex.rxjava3.core.Flowable;
import io.reactivex.rxjava3.core.Scheduler;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.internal.functions.Functions;
import io.reactivex.rxjava3.internal.functions.ObjectHelper;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableAutoConnect;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableRefCount;
import io.reactivex.rxjava3.internal.util.ConnectConsumer;
import io.reactivex.rxjava3.plugins.RxJavaPlugins;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.Objects;
import java.util.concurrent.TimeUnit;

public abstract class ConnectableFlowable<T> extends Flowable<T> {
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("none")
  public Flowable<T> autoConnect() {
    return autoConnect(1);
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("none")
  public Flowable<T> autoConnect(int paramInt) {
    return autoConnect(paramInt, Functions.emptyConsumer());
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("none")
  public Flowable<T> autoConnect(int paramInt, Consumer<? super Disposable> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "connection is null");
    if (paramInt <= 0) {
      connect(paramConsumer);
      return RxJavaPlugins.onAssembly(this);
    } 
    return RxJavaPlugins.onAssembly((Flowable)new FlowableAutoConnect(this, paramInt, paramConsumer));
  }
  
  @SchedulerSupport("none")
  public final Disposable connect() {
    ConnectConsumer connectConsumer = new ConnectConsumer();
    connect((Consumer<? super Disposable>)connectConsumer);
    return connectConsumer.disposable;
  }
  
  @SchedulerSupport("none")
  public abstract void connect(Consumer<? super Disposable> paramConsumer);
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("none")
  public Flowable<T> refCount() {
    return RxJavaPlugins.onAssembly((Flowable)new FlowableRefCount(this));
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> refCount(int paramInt) {
    return refCount(paramInt, 0L, TimeUnit.NANOSECONDS, Schedulers.trampoline());
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Flowable<T> refCount(int paramInt, long paramLong, TimeUnit paramTimeUnit) {
    return refCount(paramInt, paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Flowable<T> refCount(int paramInt, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    ObjectHelper.verifyPositive(paramInt, "subscriberCount");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableRefCount(this, paramInt, paramLong, paramTimeUnit, paramScheduler));
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Flowable<T> refCount(long paramLong, TimeUnit paramTimeUnit) {
    return refCount(1, paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @BackpressureSupport(BackpressureKind.PASS_THROUGH)
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Flowable<T> refCount(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return refCount(1, paramLong, paramTimeUnit, paramScheduler);
  }
  
  @SchedulerSupport("none")
  public abstract void reset();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\flowables\ConnectableFlowable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */