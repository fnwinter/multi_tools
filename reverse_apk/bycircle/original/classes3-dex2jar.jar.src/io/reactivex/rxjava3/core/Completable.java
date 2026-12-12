package io.reactivex.rxjava3.core;

import io.reactivex.rxjava3.annotations.BackpressureKind;
import io.reactivex.rxjava3.annotations.BackpressureSupport;
import io.reactivex.rxjava3.annotations.CheckReturnValue;
import io.reactivex.rxjava3.annotations.SchedulerSupport;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.exceptions.Exceptions;
import io.reactivex.rxjava3.functions.Action;
import io.reactivex.rxjava3.functions.BiPredicate;
import io.reactivex.rxjava3.functions.BooleanSupplier;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.functions.Function;
import io.reactivex.rxjava3.functions.Predicate;
import io.reactivex.rxjava3.functions.Supplier;
import io.reactivex.rxjava3.internal.functions.Functions;
import io.reactivex.rxjava3.internal.functions.ObjectHelper;
import io.reactivex.rxjava3.internal.fuseable.FuseToFlowable;
import io.reactivex.rxjava3.internal.fuseable.FuseToMaybe;
import io.reactivex.rxjava3.internal.fuseable.FuseToObservable;
import io.reactivex.rxjava3.internal.jdk8.CompletableFromCompletionStage;
import io.reactivex.rxjava3.internal.jdk8.CompletionStageConsumer;
import io.reactivex.rxjava3.internal.observers.BlockingDisposableMultiObserver;
import io.reactivex.rxjava3.internal.observers.BlockingMultiObserver;
import io.reactivex.rxjava3.internal.observers.CallbackCompletableObserver;
import io.reactivex.rxjava3.internal.observers.EmptyCompletableObserver;
import io.reactivex.rxjava3.internal.observers.FutureMultiObserver;
import io.reactivex.rxjava3.internal.observers.SafeCompletableObserver;
import io.reactivex.rxjava3.internal.operators.completable.CompletableAmb;
import io.reactivex.rxjava3.internal.operators.completable.CompletableAndThenCompletable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableCache;
import io.reactivex.rxjava3.internal.operators.completable.CompletableConcat;
import io.reactivex.rxjava3.internal.operators.completable.CompletableConcatArray;
import io.reactivex.rxjava3.internal.operators.completable.CompletableConcatIterable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableCreate;
import io.reactivex.rxjava3.internal.operators.completable.CompletableDefer;
import io.reactivex.rxjava3.internal.operators.completable.CompletableDelay;
import io.reactivex.rxjava3.internal.operators.completable.CompletableDetach;
import io.reactivex.rxjava3.internal.operators.completable.CompletableDisposeOn;
import io.reactivex.rxjava3.internal.operators.completable.CompletableDoFinally;
import io.reactivex.rxjava3.internal.operators.completable.CompletableDoOnEvent;
import io.reactivex.rxjava3.internal.operators.completable.CompletableEmpty;
import io.reactivex.rxjava3.internal.operators.completable.CompletableError;
import io.reactivex.rxjava3.internal.operators.completable.CompletableErrorSupplier;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromAction;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromCallable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromObservable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromPublisher;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromRunnable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromSingle;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromSupplier;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromUnsafeSource;
import io.reactivex.rxjava3.internal.operators.completable.CompletableHide;
import io.reactivex.rxjava3.internal.operators.completable.CompletableLift;
import io.reactivex.rxjava3.internal.operators.completable.CompletableMaterialize;
import io.reactivex.rxjava3.internal.operators.completable.CompletableMerge;
import io.reactivex.rxjava3.internal.operators.completable.CompletableMergeArray;
import io.reactivex.rxjava3.internal.operators.completable.CompletableMergeArrayDelayError;
import io.reactivex.rxjava3.internal.operators.completable.CompletableMergeDelayErrorIterable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableMergeIterable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableNever;
import io.reactivex.rxjava3.internal.operators.completable.CompletableObserveOn;
import io.reactivex.rxjava3.internal.operators.completable.CompletableOnErrorComplete;
import io.reactivex.rxjava3.internal.operators.completable.CompletableOnErrorReturn;
import io.reactivex.rxjava3.internal.operators.completable.CompletablePeek;
import io.reactivex.rxjava3.internal.operators.completable.CompletableResumeNext;
import io.reactivex.rxjava3.internal.operators.completable.CompletableSubscribeOn;
import io.reactivex.rxjava3.internal.operators.completable.CompletableTakeUntilCompletable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableTimeout;
import io.reactivex.rxjava3.internal.operators.completable.CompletableTimer;
import io.reactivex.rxjava3.internal.operators.completable.CompletableToFlowable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableToObservable;
import io.reactivex.rxjava3.internal.operators.completable.CompletableToSingle;
import io.reactivex.rxjava3.internal.operators.completable.CompletableUsing;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDelayWithCompletable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromCompletable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeIgnoreElementCompletable;
import io.reactivex.rxjava3.internal.operators.mixed.CompletableAndThenObservable;
import io.reactivex.rxjava3.internal.operators.mixed.CompletableAndThenPublisher;
import io.reactivex.rxjava3.internal.operators.mixed.FlowableSwitchMapCompletablePublisher;
import io.reactivex.rxjava3.internal.operators.single.SingleDelayWithCompletable;
import io.reactivex.rxjava3.observers.TestObserver;
import io.reactivex.rxjava3.plugins.RxJavaPlugins;
import io.reactivex.rxjava3.schedulers.Schedulers;
import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.concurrent.CompletionStage;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import org.reactivestreams.Publisher;

public abstract class Completable implements CompletableSource {
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable amb(Iterable<? extends CompletableSource> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableAmb(null, paramIterable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static Completable ambArray(CompletableSource... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? complete() : ((paramVarArgs.length == 1) ? wrap(paramVarArgs[0]) : RxJavaPlugins.onAssembly((Completable)new CompletableAmb(paramVarArgs, null)));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable complete() {
    return RxJavaPlugins.onAssembly(CompletableEmpty.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable concat(Iterable<? extends CompletableSource> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableConcatIterable(paramIterable));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable concat(Publisher<? extends CompletableSource> paramPublisher) {
    return concat(paramPublisher, 2);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable concat(Publisher<? extends CompletableSource> paramPublisher, int paramInt) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "prefetch");
    return RxJavaPlugins.onAssembly((Completable)new CompletableConcat(paramPublisher, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static Completable concatArray(CompletableSource... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? complete() : ((paramVarArgs.length == 1) ? wrap(paramVarArgs[0]) : RxJavaPlugins.onAssembly((Completable)new CompletableConcatArray(paramVarArgs)));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static Completable concatArrayDelayError(CompletableSource... paramVarArgs) {
    return Flowable.<CompletableSource>fromArray(paramVarArgs).concatMapCompletableDelayError(Functions.identity(), true, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable concatDelayError(Iterable<? extends CompletableSource> paramIterable) {
    return Flowable.<CompletableSource>fromIterable(paramIterable).concatMapCompletableDelayError(Functions.identity());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable concatDelayError(Publisher<? extends CompletableSource> paramPublisher) {
    return concatDelayError(paramPublisher, 2);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable concatDelayError(Publisher<? extends CompletableSource> paramPublisher, int paramInt) {
    return Flowable.<CompletableSource>fromPublisher(paramPublisher).concatMapCompletableDelayError(Functions.identity(), true, paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable create(CompletableOnSubscribe paramCompletableOnSubscribe) {
    Objects.requireNonNull(paramCompletableOnSubscribe, "source is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableCreate(paramCompletableOnSubscribe));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable defer(Supplier<? extends CompletableSource> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableDefer(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  private Completable doOnLifecycle(Consumer<? super Disposable> paramConsumer, Consumer<? super Throwable> paramConsumer1, Action paramAction1, Action paramAction2, Action paramAction3, Action paramAction4) {
    Objects.requireNonNull(paramConsumer, "onSubscribe is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    Objects.requireNonNull(paramAction1, "onComplete is null");
    Objects.requireNonNull(paramAction2, "onTerminate is null");
    Objects.requireNonNull(paramAction3, "onAfterTerminate is null");
    Objects.requireNonNull(paramAction4, "onDispose is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletablePeek(this, paramConsumer, paramConsumer1, paramAction1, paramAction2, paramAction3, paramAction4));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable error(Supplier<? extends Throwable> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableErrorSupplier(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable error(Throwable paramThrowable) {
    Objects.requireNonNull(paramThrowable, "throwable is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableError(paramThrowable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable fromAction(Action paramAction) {
    Objects.requireNonNull(paramAction, "action is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromAction(paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable fromCallable(Callable<?> paramCallable) {
    Objects.requireNonNull(paramCallable, "callable is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromCallable(paramCallable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable fromCompletionStage(CompletionStage<?> paramCompletionStage) {
    Objects.requireNonNull(paramCompletionStage, "stage is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromCompletionStage(paramCompletionStage));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable fromFuture(Future<?> paramFuture) {
    Objects.requireNonNull(paramFuture, "future is null");
    return fromAction(Functions.futureAction(paramFuture));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Completable fromMaybe(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "maybe is null");
    return RxJavaPlugins.onAssembly((Completable)new MaybeIgnoreElementCompletable(paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Completable fromObservable(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "observable is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromObservable(paramObservableSource));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Completable fromPublisher(Publisher<T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "publisher is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromPublisher(paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable fromRunnable(Runnable paramRunnable) {
    Objects.requireNonNull(paramRunnable, "run is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromRunnable(paramRunnable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Completable fromSingle(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "single is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromSingle(paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable fromSupplier(Supplier<?> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromSupplier(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable merge(Iterable<? extends CompletableSource> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableMergeIterable(paramIterable));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable merge(Publisher<? extends CompletableSource> paramPublisher) {
    return merge0(paramPublisher, 2147483647, false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable merge(Publisher<? extends CompletableSource> paramPublisher, int paramInt) {
    return merge0(paramPublisher, paramInt, false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  private static Completable merge0(Publisher<? extends CompletableSource> paramPublisher, int paramInt, boolean paramBoolean) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "maxConcurrency");
    return RxJavaPlugins.onAssembly((Completable)new CompletableMerge(paramPublisher, paramInt, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static Completable mergeArray(CompletableSource... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? complete() : ((paramVarArgs.length == 1) ? wrap(paramVarArgs[0]) : RxJavaPlugins.onAssembly((Completable)new CompletableMergeArray(paramVarArgs)));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static Completable mergeArrayDelayError(CompletableSource... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableMergeArrayDelayError(paramVarArgs));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable mergeDelayError(Iterable<? extends CompletableSource> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableMergeDelayErrorIterable(paramIterable));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable mergeDelayError(Publisher<? extends CompletableSource> paramPublisher) {
    return merge0(paramPublisher, 2147483647, true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable mergeDelayError(Publisher<? extends CompletableSource> paramPublisher, int paramInt) {
    return merge0(paramPublisher, paramInt, true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable never() {
    return RxJavaPlugins.onAssembly(CompletableNever.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Single<Boolean> sequenceEqual(CompletableSource paramCompletableSource1, CompletableSource paramCompletableSource2) {
    Objects.requireNonNull(paramCompletableSource1, "source1 is null");
    Objects.requireNonNull(paramCompletableSource2, "source2 is null");
    return mergeArrayDelayError(new CompletableSource[] { paramCompletableSource1, paramCompletableSource2 }).andThen(Single.just(Boolean.valueOf(true)));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable switchOnNext(Publisher<? extends CompletableSource> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new FlowableSwitchMapCompletablePublisher(paramPublisher, Functions.identity(), false));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable switchOnNextDelayError(Publisher<? extends CompletableSource> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Completable)new FlowableSwitchMapCompletablePublisher(paramPublisher, Functions.identity(), true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  private Completable timeout0(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableTimeout(this, paramLong, paramTimeUnit, paramScheduler, paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Completable timer(long paramLong, TimeUnit paramTimeUnit) {
    return timer(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Completable timer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableTimer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  private static NullPointerException toNpe(Throwable paramThrowable) {
    NullPointerException nullPointerException = new NullPointerException("Actually not, but can't pass out an exception otherwise...");
    nullPointerException.initCause(paramThrowable);
    return nullPointerException;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable unsafeCreate(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "onSubscribe is null");
    if (!(paramCompletableSource instanceof Completable))
      return RxJavaPlugins.onAssembly((Completable)new CompletableFromUnsafeSource(paramCompletableSource)); 
    throw new IllegalArgumentException("Use of unsafeCreate(Completable)!");
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <R> Completable using(Supplier<R> paramSupplier, Function<? super R, ? extends CompletableSource> paramFunction, Consumer<? super R> paramConsumer) {
    return using(paramSupplier, paramFunction, paramConsumer, true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <R> Completable using(Supplier<R> paramSupplier, Function<? super R, ? extends CompletableSource> paramFunction, Consumer<? super R> paramConsumer, boolean paramBoolean) {
    Objects.requireNonNull(paramSupplier, "resourceSupplier is null");
    Objects.requireNonNull(paramFunction, "sourceSupplier is null");
    Objects.requireNonNull(paramConsumer, "resourceCleanup is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableUsing(paramSupplier, paramFunction, paramConsumer, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Completable wrap(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "source is null");
    return (paramCompletableSource instanceof Completable) ? RxJavaPlugins.onAssembly((Completable)paramCompletableSource) : RxJavaPlugins.onAssembly((Completable)new CompletableFromUnsafeSource(paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable ambWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return ambArray(new CompletableSource[] { this, paramCompletableSource });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable andThen(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "next is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableAndThenCompletable(this, paramCompletableSource));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Flowable<T> andThen(Publisher<T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "next is null");
    return RxJavaPlugins.onAssembly((Flowable)new CompletableAndThenPublisher(this, paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Maybe<T> andThen(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "next is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDelayWithCompletable(paramMaybeSource, this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Observable<T> andThen(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "next is null");
    return RxJavaPlugins.onAssembly((Observable)new CompletableAndThenObservable(this, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Single<T> andThen(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "next is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDelayWithCompletable(paramSingleSource, this));
  }
  
  @SchedulerSupport("none")
  public final void blockingAwait() {
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((CompletableObserver)blockingMultiObserver);
    blockingMultiObserver.blockingGet();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final boolean blockingAwait(long paramLong, TimeUnit paramTimeUnit) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((CompletableObserver)blockingMultiObserver);
    return blockingMultiObserver.blockingAwait(paramLong, paramTimeUnit);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe() {
    blockingSubscribe(Functions.EMPTY_ACTION, Functions.ERROR_CONSUMER);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(CompletableObserver paramCompletableObserver) {
    Objects.requireNonNull(paramCompletableObserver, "observer is null");
    BlockingDisposableMultiObserver blockingDisposableMultiObserver = new BlockingDisposableMultiObserver();
    paramCompletableObserver.onSubscribe((Disposable)blockingDisposableMultiObserver);
    subscribe((CompletableObserver)blockingDisposableMultiObserver);
    blockingDisposableMultiObserver.blockingConsume(paramCompletableObserver);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Action paramAction) {
    blockingSubscribe(paramAction, Functions.ERROR_CONSUMER);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Action paramAction, Consumer<? super Throwable> paramConsumer) {
    Objects.requireNonNull(paramAction, "onComplete is null");
    Objects.requireNonNull(paramConsumer, "onError is null");
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((CompletableObserver)blockingMultiObserver);
    blockingMultiObserver.blockingConsume(Functions.emptyConsumer(), paramConsumer, paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable cache() {
    return RxJavaPlugins.onAssembly((Completable)new CompletableCache(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable compose(CompletableTransformer paramCompletableTransformer) {
    return wrap(((CompletableTransformer)Objects.<CompletableTransformer>requireNonNull(paramCompletableTransformer, "transformer is null")).apply(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableAndThenCompletable(this, paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Completable delay(long paramLong, TimeUnit paramTimeUnit) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delay(paramLong, paramTimeUnit, paramScheduler, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableDelay(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Completable delaySubscription(long paramLong, TimeUnit paramTimeUnit) {
    return delaySubscription(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable delaySubscription(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return timer(paramLong, paramTimeUnit, paramScheduler).andThen(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doAfterTerminate(Action paramAction) {
    return doOnLifecycle(Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, paramAction, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doFinally(Action paramAction) {
    Objects.requireNonNull(paramAction, "onFinally is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableDoFinally(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnComplete(Action paramAction) {
    return doOnLifecycle(Functions.emptyConsumer(), Functions.emptyConsumer(), paramAction, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnDispose(Action paramAction) {
    return doOnLifecycle(Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnError(Consumer<? super Throwable> paramConsumer) {
    return doOnLifecycle(Functions.emptyConsumer(), paramConsumer, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnEvent(Consumer<? super Throwable> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onEvent is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableDoOnEvent(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnLifecycle(Consumer<? super Disposable> paramConsumer, Action paramAction) {
    return doOnLifecycle(paramConsumer, Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnSubscribe(Consumer<? super Disposable> paramConsumer) {
    return doOnLifecycle(paramConsumer, Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable doOnTerminate(Action paramAction) {
    return doOnLifecycle(Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, paramAction, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable hide() {
    return RxJavaPlugins.onAssembly((Completable)new CompletableHide(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable lift(CompletableOperator paramCompletableOperator) {
    Objects.requireNonNull(paramCompletableOperator, "onLift is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableLift(this, paramCompletableOperator));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Single<Notification<T>> materialize() {
    return RxJavaPlugins.onAssembly((Single)new CompletableMaterialize(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable mergeWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return mergeArray(new CompletableSource[] { this, paramCompletableSource });
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable observeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableObserveOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable onErrorComplete() {
    return onErrorComplete(Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable onErrorComplete(Predicate<? super Throwable> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableOnErrorComplete(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable onErrorResumeNext(Function<? super Throwable, ? extends CompletableSource> paramFunction) {
    Objects.requireNonNull(paramFunction, "fallbackSupplier is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableResumeNext(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable onErrorResumeWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "fallback is null");
    return onErrorResumeNext(Functions.justFunction(paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Maybe<T> onErrorReturn(Function<? super Throwable, ? extends T> paramFunction) {
    Objects.requireNonNull(paramFunction, "itemSupplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new CompletableOnErrorReturn(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Maybe<T> onErrorReturnItem(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return onErrorReturn(Functions.justFunction(paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable onTerminateDetach() {
    return RxJavaPlugins.onAssembly((Completable)new CompletableDetach(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable repeat() {
    return fromPublisher(toFlowable().repeat());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable repeat(long paramLong) {
    return fromPublisher(toFlowable().repeat(paramLong));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable repeatUntil(BooleanSupplier paramBooleanSupplier) {
    return fromPublisher(toFlowable().repeatUntil(paramBooleanSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable repeatWhen(Function<? super Flowable<Object>, ? extends Publisher<?>> paramFunction) {
    return fromPublisher(toFlowable().repeatWhen(paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retry() {
    return fromPublisher(toFlowable().retry());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retry(long paramLong) {
    return fromPublisher(toFlowable().retry(paramLong));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retry(long paramLong, Predicate<? super Throwable> paramPredicate) {
    return fromPublisher(toFlowable().retry(paramLong, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retry(BiPredicate<? super Integer, ? super Throwable> paramBiPredicate) {
    return fromPublisher(toFlowable().retry(paramBiPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retry(Predicate<? super Throwable> paramPredicate) {
    return fromPublisher(toFlowable().retry(paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retryUntil(BooleanSupplier paramBooleanSupplier) {
    Objects.requireNonNull(paramBooleanSupplier, "stop is null");
    return retry(Long.MAX_VALUE, Functions.predicateReverseFor(paramBooleanSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable retryWhen(Function<? super Flowable<Throwable>, ? extends Publisher<?>> paramFunction) {
    return fromPublisher(toFlowable().retryWhen(paramFunction));
  }
  
  @SchedulerSupport("none")
  public final void safeSubscribe(CompletableObserver paramCompletableObserver) {
    Objects.requireNonNull(paramCompletableObserver, "observer is null");
    subscribe((CompletableObserver)new SafeCompletableObserver(paramCompletableObserver));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable startWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return concatArray(new CompletableSource[] { paramCompletableSource, this });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Flowable<T> startWith(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return Flowable.concat(Maybe.<T>wrap(paramMaybeSource).toFlowable(), toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Flowable<T> startWith(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return Flowable.concat(Single.<T>wrap(paramSingleSource).toFlowable(), toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Flowable<T> startWith(Publisher<T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "other is null");
    return toFlowable().startWith(paramPublisher);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Observable<T> startWith(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return Observable.<T>wrap(paramObservableSource).concatWith(toObservable());
  }
  
  @SchedulerSupport("none")
  public final Disposable subscribe() {
    EmptyCompletableObserver emptyCompletableObserver = new EmptyCompletableObserver();
    subscribe((CompletableObserver)emptyCompletableObserver);
    return (Disposable)emptyCompletableObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Action paramAction) {
    Objects.requireNonNull(paramAction, "onComplete is null");
    CallbackCompletableObserver callbackCompletableObserver = new CallbackCompletableObserver(paramAction);
    subscribe((CompletableObserver)callbackCompletableObserver);
    return (Disposable)callbackCompletableObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Action paramAction, Consumer<? super Throwable> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onError is null");
    Objects.requireNonNull(paramAction, "onComplete is null");
    CallbackCompletableObserver callbackCompletableObserver = new CallbackCompletableObserver(paramConsumer, paramAction);
    subscribe((CompletableObserver)callbackCompletableObserver);
    return (Disposable)callbackCompletableObserver;
  }
  
  @SchedulerSupport("none")
  public final void subscribe(CompletableObserver paramCompletableObserver) {
    Objects.requireNonNull(paramCompletableObserver, "observer is null");
    try {
      return;
    } catch (NullPointerException nullPointerException) {
      throw nullPointerException;
    } finally {
      paramCompletableObserver = null;
      Exceptions.throwIfFatal((Throwable)paramCompletableObserver);
      RxJavaPlugins.onError((Throwable)paramCompletableObserver);
    } 
  }
  
  protected abstract void subscribeActual(CompletableObserver paramCompletableObserver);
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable subscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableSubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <E extends CompletableObserver> E subscribeWith(E paramE) {
    subscribe((CompletableObserver)paramE);
    return paramE;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable takeUntil(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableTakeUntilCompletable(this, paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<Void> test() {
    TestObserver<Void> testObserver = new TestObserver();
    subscribe((CompletableObserver)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<Void> test(boolean paramBoolean) {
    TestObserver<Void> testObserver = new TestObserver();
    if (paramBoolean)
      testObserver.dispose(); 
    subscribe((CompletableObserver)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Completable timeout(long paramLong, TimeUnit paramTimeUnit) {
    return timeout0(paramLong, paramTimeUnit, Schedulers.computation(), null);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Completable timeout(long paramLong, TimeUnit paramTimeUnit, CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "fallback is null");
    return timeout0(paramLong, paramTimeUnit, Schedulers.computation(), paramCompletableSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return timeout0(paramLong, paramTimeUnit, paramScheduler, null);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "fallback is null");
    return timeout0(paramLong, paramTimeUnit, paramScheduler, paramCompletableSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> R to(CompletableConverter<? extends R> paramCompletableConverter) {
    return ((CompletableConverter<R>)Objects.<CompletableConverter<? extends R>>requireNonNull(paramCompletableConverter, "converter is null")).apply(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> CompletionStage<T> toCompletionStage(T paramT) {
    return (CompletionStage<T>)subscribeWith(new CompletionStageConsumer(true, paramT));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Flowable<T> toFlowable() {
    return (this instanceof FuseToFlowable) ? ((FuseToFlowable)this).fuseToFlowable() : RxJavaPlugins.onAssembly((Flowable)new CompletableToFlowable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Future<Void> toFuture() {
    return (Future<Void>)subscribeWith(new FutureMultiObserver());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Maybe<T> toMaybe() {
    return (this instanceof FuseToMaybe) ? ((FuseToMaybe)this).fuseToMaybe() : RxJavaPlugins.onAssembly((Maybe)new MaybeFromCompletable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Observable<T> toObservable() {
    return (this instanceof FuseToObservable) ? ((FuseToObservable)this).fuseToObservable() : RxJavaPlugins.onAssembly((Observable)new CompletableToObservable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Single<T> toSingle(Supplier<? extends T> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "completionValueSupplier is null");
    return RxJavaPlugins.onAssembly((Single)new CompletableToSingle(this, paramSupplier, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T> Single<T> toSingleDefault(T paramT) {
    Objects.requireNonNull(paramT, "completionValue is null");
    return RxJavaPlugins.onAssembly((Single)new CompletableToSingle(this, null, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Completable unsubscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Completable)new CompletableDisposeOn(this, paramScheduler));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Completable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */