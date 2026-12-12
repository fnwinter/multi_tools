package io.reactivex.rxjava3.core;

import io.reactivex.rxjava3.annotations.BackpressureKind;
import io.reactivex.rxjava3.annotations.BackpressureSupport;
import io.reactivex.rxjava3.annotations.CheckReturnValue;
import io.reactivex.rxjava3.annotations.SchedulerSupport;
import io.reactivex.rxjava3.disposables.Disposable;
import io.reactivex.rxjava3.exceptions.Exceptions;
import io.reactivex.rxjava3.functions.Action;
import io.reactivex.rxjava3.functions.BiConsumer;
import io.reactivex.rxjava3.functions.BiFunction;
import io.reactivex.rxjava3.functions.BiPredicate;
import io.reactivex.rxjava3.functions.BooleanSupplier;
import io.reactivex.rxjava3.functions.Consumer;
import io.reactivex.rxjava3.functions.Function;
import io.reactivex.rxjava3.functions.Function3;
import io.reactivex.rxjava3.functions.Function4;
import io.reactivex.rxjava3.functions.Function5;
import io.reactivex.rxjava3.functions.Function6;
import io.reactivex.rxjava3.functions.Function7;
import io.reactivex.rxjava3.functions.Function8;
import io.reactivex.rxjava3.functions.Function9;
import io.reactivex.rxjava3.functions.Predicate;
import io.reactivex.rxjava3.functions.Supplier;
import io.reactivex.rxjava3.internal.functions.Functions;
import io.reactivex.rxjava3.internal.functions.ObjectHelper;
import io.reactivex.rxjava3.internal.fuseable.FuseToFlowable;
import io.reactivex.rxjava3.internal.fuseable.FuseToObservable;
import io.reactivex.rxjava3.internal.jdk8.CompletionStageConsumer;
import io.reactivex.rxjava3.internal.jdk8.MaybeFlattenStreamAsFlowable;
import io.reactivex.rxjava3.internal.jdk8.MaybeFlattenStreamAsObservable;
import io.reactivex.rxjava3.internal.jdk8.MaybeFromCompletionStage;
import io.reactivex.rxjava3.internal.jdk8.MaybeMapOptional;
import io.reactivex.rxjava3.internal.observers.BlockingDisposableMultiObserver;
import io.reactivex.rxjava3.internal.observers.BlockingMultiObserver;
import io.reactivex.rxjava3.internal.observers.FutureMultiObserver;
import io.reactivex.rxjava3.internal.observers.SafeMaybeObserver;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableElementAtMaybePublisher;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableFlatMapMaybePublisher;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeAmb;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeCache;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeCallbackObserver;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeConcatArray;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeConcatArrayDelayError;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeConcatIterable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeContains;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeCount;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeCreate;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDefer;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDelay;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDelayOtherPublisher;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDelaySubscriptionOtherPublisher;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDematerialize;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDetach;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDoAfterSuccess;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDoFinally;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDoOnEvent;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDoOnLifecycle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeDoOnTerminate;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeEmpty;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeEqualSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeError;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeErrorCallable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFilter;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatMapBiSelector;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatMapCompletable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatMapIterableFlowable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatMapIterableObservable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatMapNotification;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatMapSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFlatten;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromAction;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromCallable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromCompletable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromFuture;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromRunnable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromSupplier;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeHide;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeIgnoreElementCompletable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeIsEmptySingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeJust;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeLift;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeMap;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeMaterialize;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeMergeArray;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeNever;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeObserveOn;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeOnErrorComplete;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeOnErrorNext;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeOnErrorReturn;
import io.reactivex.rxjava3.internal.operators.maybe.MaybePeek;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeSubscribeOn;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeSwitchIfEmpty;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeSwitchIfEmptySingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeTakeUntilMaybe;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeTakeUntilPublisher;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeTimeInterval;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeTimeoutMaybe;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeTimeoutPublisher;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeTimer;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeToFlowable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeToObservable;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeToPublisher;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeToSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeUnsafeCreate;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeUnsubscribeOn;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeUsing;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeZipArray;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeZipIterable;
import io.reactivex.rxjava3.internal.operators.mixed.FlowableConcatMapMaybePublisher;
import io.reactivex.rxjava3.internal.operators.mixed.FlowableSwitchMapMaybePublisher;
import io.reactivex.rxjava3.internal.operators.mixed.MaybeFlatMapObservable;
import io.reactivex.rxjava3.internal.operators.mixed.MaybeFlatMapPublisher;
import io.reactivex.rxjava3.internal.operators.observable.ObservableElementAtMaybe;
import io.reactivex.rxjava3.internal.util.ErrorMode;
import io.reactivex.rxjava3.observers.TestObserver;
import io.reactivex.rxjava3.plugins.RxJavaPlugins;
import io.reactivex.rxjava3.schedulers.Schedulers;
import io.reactivex.rxjava3.schedulers.Timed;
import java.util.Objects;
import java.util.Optional;
import java.util.concurrent.Callable;
import java.util.concurrent.CompletionStage;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;
import org.reactivestreams.Publisher;

public abstract class Maybe<T> implements MaybeSource<T> {
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> amb(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeAmb(null, paramIterable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Maybe<T> ambArray(MaybeSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? empty() : ((paramVarArgs.length == 1) ? wrap((MaybeSource)paramVarArgs[0]) : RxJavaPlugins.onAssembly((Maybe)new MaybeAmb((MaybeSource[])paramVarArgs, null)));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    return concatArray((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, MaybeSource<? extends T> paramMaybeSource3) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramMaybeSource3, "source3 is null");
    return concatArray((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2, paramMaybeSource3 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, MaybeSource<? extends T> paramMaybeSource3, MaybeSource<? extends T> paramMaybeSource4) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramMaybeSource3, "source3 is null");
    Objects.requireNonNull(paramMaybeSource4, "source4 is null");
    return concatArray((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new MaybeConcatIterable(paramIterable));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    return concat(paramPublisher, 2);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(Publisher<? extends MaybeSource<? extends T>> paramPublisher, int paramInt) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "prefetch");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableConcatMapMaybePublisher(paramPublisher, Functions.identity(), ErrorMode.IMMEDIATE, paramInt));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArray(MaybeSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? Flowable.empty() : ((paramVarArgs.length == 1) ? RxJavaPlugins.onAssembly((Flowable)new MaybeToFlowable(paramVarArgs[0])) : RxJavaPlugins.onAssembly((Flowable)new MaybeConcatArray((MaybeSource[])paramVarArgs)));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArrayDelayError(MaybeSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? Flowable.empty() : ((paramVarArgs.length == 1) ? RxJavaPlugins.onAssembly((Flowable)new MaybeToFlowable(paramVarArgs[0])) : RxJavaPlugins.onAssembly((Flowable)new MaybeConcatArrayDelayError((MaybeSource[])paramVarArgs)));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArrayEager(MaybeSource<? extends T>... paramVarArgs) {
    return Flowable.<MaybeSource<? extends T>>fromArray(paramVarArgs).concatMapEager(MaybeToPublisher.instance());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArrayEagerDelayError(MaybeSource<? extends T>... paramVarArgs) {
    return Flowable.<MaybeSource<? extends T>>fromArray(paramVarArgs).concatMapEagerDelayError(MaybeToPublisher.instance(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatDelayError(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).concatMapMaybeDelayError(Functions.identity());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    return Flowable.<MaybeSource<? extends T>>fromPublisher(paramPublisher).concatMapMaybeDelayError(Functions.identity());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher, int paramInt) {
    return Flowable.<MaybeSource<? extends T>>fromPublisher(paramPublisher).concatMapMaybeDelayError(Functions.identity(), true, paramInt);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(MaybeToPublisher.instance(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Iterable<? extends MaybeSource<? extends T>> paramIterable, int paramInt) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(MaybeToPublisher.instance(), false, paramInt, 1);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    return Flowable.<MaybeSource<? extends T>>fromPublisher(paramPublisher).concatMapEager(MaybeToPublisher.instance());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Publisher<? extends MaybeSource<? extends T>> paramPublisher, int paramInt) {
    return Flowable.<MaybeSource<? extends T>>fromPublisher(paramPublisher).concatMapEager(MaybeToPublisher.instance(), paramInt, 1);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(MaybeToPublisher.instance(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Iterable<? extends MaybeSource<? extends T>> paramIterable, int paramInt) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(MaybeToPublisher.instance(), true, paramInt, 1);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    return Flowable.<MaybeSource<? extends T>>fromPublisher(paramPublisher).concatMapEagerDelayError(MaybeToPublisher.instance(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher, int paramInt) {
    return Flowable.<MaybeSource<? extends T>>fromPublisher(paramPublisher).concatMapEagerDelayError(MaybeToPublisher.instance(), true, paramInt, 1);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> create(MaybeOnSubscribe<T> paramMaybeOnSubscribe) {
    Objects.requireNonNull(paramMaybeOnSubscribe, "onSubscribe is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeCreate(paramMaybeOnSubscribe));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> defer(Supplier<? extends MaybeSource<? extends T>> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDefer(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> empty() {
    return RxJavaPlugins.onAssembly((Maybe)MaybeEmpty.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> error(Supplier<? extends Throwable> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeErrorCallable(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> error(Throwable paramThrowable) {
    Objects.requireNonNull(paramThrowable, "throwable is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeError(paramThrowable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromAction(Action paramAction) {
    Objects.requireNonNull(paramAction, "action is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromAction(paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromCallable(Callable<? extends T> paramCallable) {
    Objects.requireNonNull(paramCallable, "callable is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromCallable(paramCallable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromCompletable(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "completableSource is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromCompletable(paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromCompletionStage(CompletionStage<T> paramCompletionStage) {
    Objects.requireNonNull(paramCompletionStage, "stage is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromCompletionStage(paramCompletionStage));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromFuture(Future<? extends T> paramFuture) {
    Objects.requireNonNull(paramFuture, "future is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromFuture(paramFuture, 0L, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromFuture(Future<? extends T> paramFuture, long paramLong, TimeUnit paramTimeUnit) {
    Objects.requireNonNull(paramFuture, "future is null");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromFuture(paramFuture, paramLong, paramTimeUnit));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromObservable(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "source is null");
    return RxJavaPlugins.onAssembly((Maybe)new ObservableElementAtMaybe(paramObservableSource, 0L));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromOptional(Optional<T> paramOptional) {
    Objects.requireNonNull(paramOptional, "optional is null");
    return paramOptional.<Maybe<T>>map(new Maybe$$ExternalSyntheticLambda0()).orElseGet(new Maybe$$ExternalSyntheticLambda1());
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromPublisher(Publisher<T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "source is null");
    return RxJavaPlugins.onAssembly((Maybe)new FlowableElementAtMaybePublisher(paramPublisher, 0L));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromRunnable(Runnable paramRunnable) {
    Objects.requireNonNull(paramRunnable, "run is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromRunnable(paramRunnable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromSingle(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "single is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromSingle(paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> fromSupplier(Supplier<? extends T> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFromSupplier(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> just(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeJust(paramT));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    return mergeArray((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, MaybeSource<? extends T> paramMaybeSource3) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramMaybeSource3, "source3 is null");
    return mergeArray((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2, paramMaybeSource3 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, MaybeSource<? extends T> paramMaybeSource3, MaybeSource<? extends T> paramMaybeSource4) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramMaybeSource3, "source3 is null");
    Objects.requireNonNull(paramMaybeSource4, "source4 is null");
    return mergeArray((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).flatMapMaybe(Functions.identity(), false, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    return merge(paramPublisher, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(Publisher<? extends MaybeSource<? extends T>> paramPublisher, int paramInt) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "maxConcurrency");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableFlatMapMaybePublisher(paramPublisher, Functions.identity(), false, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> merge(MaybeSource<? extends MaybeSource<? extends T>> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "source is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFlatten(paramMaybeSource, Functions.identity()));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> mergeArray(MaybeSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? Flowable.empty() : ((paramVarArgs.length == 1) ? RxJavaPlugins.onAssembly((Flowable)new MaybeToFlowable(paramVarArgs[0])) : RxJavaPlugins.onAssembly((Flowable)new MaybeMergeArray((MaybeSource[])paramVarArgs)));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> mergeArrayDelayError(MaybeSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return Flowable.<MaybeSource<? extends T>>fromArray(paramVarArgs).flatMapMaybe(Functions.identity(), true, Math.max(1, paramVarArgs.length));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    return mergeArrayDelayError((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, MaybeSource<? extends T> paramMaybeSource3) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramMaybeSource3, "source3 is null");
    return mergeArrayDelayError((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2, paramMaybeSource3 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, MaybeSource<? extends T> paramMaybeSource3, MaybeSource<? extends T> paramMaybeSource4) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramMaybeSource3, "source3 is null");
    Objects.requireNonNull(paramMaybeSource4, "source4 is null");
    return mergeArrayDelayError((MaybeSource<? extends T>[])new MaybeSource[] { paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4 });
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(Iterable<? extends MaybeSource<? extends T>> paramIterable) {
    return Flowable.<MaybeSource<? extends T>>fromIterable(paramIterable).flatMapMaybe(Functions.identity(), true, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    return mergeDelayError(paramPublisher, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher, int paramInt) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "maxConcurrency");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableFlatMapMaybePublisher(paramPublisher, Functions.identity(), true, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> never() {
    return RxJavaPlugins.onAssembly((Maybe)MaybeNever.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2) {
    return sequenceEqual(paramMaybeSource1, paramMaybeSource2, ObjectHelper.equalsPredicate());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(MaybeSource<? extends T> paramMaybeSource1, MaybeSource<? extends T> paramMaybeSource2, BiPredicate<? super T, ? super T> paramBiPredicate) {
    Objects.requireNonNull(paramMaybeSource1, "source1 is null");
    Objects.requireNonNull(paramMaybeSource2, "source2 is null");
    Objects.requireNonNull(paramBiPredicate, "isEqual is null");
    return RxJavaPlugins.onAssembly((Single)new MaybeEqualSingle(paramMaybeSource1, paramMaybeSource2, paramBiPredicate));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> switchOnNext(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableSwitchMapMaybePublisher(paramPublisher, Functions.identity(), false));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> switchOnNextDelayError(Publisher<? extends MaybeSource<? extends T>> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableSwitchMapMaybePublisher(paramPublisher, Functions.identity(), true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Maybe<Long> timer(long paramLong, TimeUnit paramTimeUnit) {
    return timer(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Maybe<Long> timer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimer(Math.max(0L, paramLong), paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> unsafeCreate(MaybeSource<T> paramMaybeSource) {
    if (!(paramMaybeSource instanceof Maybe)) {
      Objects.requireNonNull(paramMaybeSource, "onSubscribe is null");
      return RxJavaPlugins.onAssembly((Maybe)new MaybeUnsafeCreate(paramMaybeSource));
    } 
    throw new IllegalArgumentException("unsafeCreate(Maybe) should be upgraded");
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, D> Maybe<T> using(Supplier<? extends D> paramSupplier, Function<? super D, ? extends MaybeSource<? extends T>> paramFunction, Consumer<? super D> paramConsumer) {
    return using(paramSupplier, paramFunction, paramConsumer, true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, D> Maybe<T> using(Supplier<? extends D> paramSupplier, Function<? super D, ? extends MaybeSource<? extends T>> paramFunction, Consumer<? super D> paramConsumer, boolean paramBoolean) {
    Objects.requireNonNull(paramSupplier, "resourceSupplier is null");
    Objects.requireNonNull(paramFunction, "sourceSupplier is null");
    Objects.requireNonNull(paramConsumer, "resourceCleanup is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeUsing(paramSupplier, paramFunction, paramConsumer, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Maybe<T> wrap(MaybeSource<T> paramMaybeSource) {
    if (paramMaybeSource instanceof Maybe)
      return RxJavaPlugins.onAssembly((Maybe)paramMaybeSource); 
    Objects.requireNonNull(paramMaybeSource, "source is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeUnsafeCreate(paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, T9, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, MaybeSource<? extends T4> paramMaybeSource3, MaybeSource<? extends T5> paramMaybeSource4, MaybeSource<? extends T6> paramMaybeSource5, MaybeSource<? extends T7> paramMaybeSource6, MaybeSource<? extends T8> paramMaybeSource7, MaybeSource<? extends T9> paramMaybeSource8, Function9<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? super T9, ? extends R> paramFunction9) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramMaybeSource3, "source4 is null");
    Objects.requireNonNull(paramMaybeSource4, "source5 is null");
    Objects.requireNonNull(paramMaybeSource5, "source6 is null");
    Objects.requireNonNull(paramMaybeSource6, "source7 is null");
    Objects.requireNonNull(paramMaybeSource7, "source8 is null");
    Objects.requireNonNull(paramMaybeSource8, "source9 is null");
    Objects.requireNonNull(paramFunction9, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction9), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4, paramMaybeSource5, paramMaybeSource6, paramMaybeSource7, paramMaybeSource8 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, MaybeSource<? extends T4> paramMaybeSource3, MaybeSource<? extends T5> paramMaybeSource4, MaybeSource<? extends T6> paramMaybeSource5, MaybeSource<? extends T7> paramMaybeSource6, MaybeSource<? extends T8> paramMaybeSource7, Function8<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? extends R> paramFunction8) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramMaybeSource3, "source4 is null");
    Objects.requireNonNull(paramMaybeSource4, "source5 is null");
    Objects.requireNonNull(paramMaybeSource5, "source6 is null");
    Objects.requireNonNull(paramMaybeSource6, "source7 is null");
    Objects.requireNonNull(paramMaybeSource7, "source8 is null");
    Objects.requireNonNull(paramFunction8, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction8), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4, paramMaybeSource5, paramMaybeSource6, paramMaybeSource7 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, MaybeSource<? extends T4> paramMaybeSource3, MaybeSource<? extends T5> paramMaybeSource4, MaybeSource<? extends T6> paramMaybeSource5, MaybeSource<? extends T7> paramMaybeSource6, Function7<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? extends R> paramFunction7) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramMaybeSource3, "source4 is null");
    Objects.requireNonNull(paramMaybeSource4, "source5 is null");
    Objects.requireNonNull(paramMaybeSource5, "source6 is null");
    Objects.requireNonNull(paramMaybeSource6, "source7 is null");
    Objects.requireNonNull(paramFunction7, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction7), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4, paramMaybeSource5, paramMaybeSource6 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, MaybeSource<? extends T4> paramMaybeSource3, MaybeSource<? extends T5> paramMaybeSource4, MaybeSource<? extends T6> paramMaybeSource5, Function6<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? extends R> paramFunction6) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramMaybeSource3, "source4 is null");
    Objects.requireNonNull(paramMaybeSource4, "source5 is null");
    Objects.requireNonNull(paramMaybeSource5, "source6 is null");
    Objects.requireNonNull(paramFunction6, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction6), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4, paramMaybeSource5 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, MaybeSource<? extends T4> paramMaybeSource3, MaybeSource<? extends T5> paramMaybeSource4, Function5<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? extends R> paramFunction5) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramMaybeSource3, "source4 is null");
    Objects.requireNonNull(paramMaybeSource4, "source5 is null");
    Objects.requireNonNull(paramFunction5, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction5), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2, paramMaybeSource3, paramMaybeSource4 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, MaybeSource<? extends T4> paramMaybeSource3, Function4<? super T1, ? super T2, ? super T3, ? super T4, ? extends R> paramFunction4) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramMaybeSource3, "source4 is null");
    Objects.requireNonNull(paramFunction4, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction4), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2, paramMaybeSource3 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, MaybeSource<? extends T3> paramMaybeSource2, Function3<? super T1, ? super T2, ? super T3, ? extends R> paramFunction3) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramMaybeSource2, "source3 is null");
    Objects.requireNonNull(paramFunction3, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction3), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1, paramMaybeSource2 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, R> Maybe<R> zip(MaybeSource<? extends T1> paramMaybeSource, MaybeSource<? extends T2> paramMaybeSource1, BiFunction<? super T1, ? super T2, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramMaybeSource, "source1 is null");
    Objects.requireNonNull(paramMaybeSource1, "source2 is null");
    Objects.requireNonNull(paramBiFunction, "zipper is null");
    return zipArray(Functions.toFunction(paramBiFunction), (MaybeSource<?>[])new MaybeSource[] { paramMaybeSource, paramMaybeSource1 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Maybe<R> zip(Iterable<? extends MaybeSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction) {
    Objects.requireNonNull(paramFunction, "zipper is null");
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeZipIterable(paramIterable, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T, R> Maybe<R> zipArray(Function<? super Object[], ? extends R> paramFunction, MaybeSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    if (paramVarArgs.length == 0)
      return empty(); 
    Objects.requireNonNull(paramFunction, "zipper is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeZipArray((MaybeSource[])paramVarArgs, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> ambWith(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return ambArray((MaybeSource<? extends T>[])new MaybeSource[] { this, paramMaybeSource });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingGet() {
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((MaybeObserver<? super T>)blockingMultiObserver);
    return (T)blockingMultiObserver.blockingGet();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingGet(T paramT) {
    Objects.requireNonNull(paramT, "defaultValue is null");
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((MaybeObserver<? super T>)blockingMultiObserver);
    return (T)blockingMultiObserver.blockingGet(paramT);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe() {
    blockingSubscribe(Functions.emptyConsumer(), Functions.ERROR_CONSUMER, Functions.EMPTY_ACTION);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(MaybeObserver<? super T> paramMaybeObserver) {
    Objects.requireNonNull(paramMaybeObserver, "observer is null");
    BlockingDisposableMultiObserver blockingDisposableMultiObserver = new BlockingDisposableMultiObserver();
    paramMaybeObserver.onSubscribe((Disposable)blockingDisposableMultiObserver);
    subscribe((MaybeObserver<? super T>)blockingDisposableMultiObserver);
    blockingDisposableMultiObserver.blockingConsume(paramMaybeObserver);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer) {
    blockingSubscribe(paramConsumer, Functions.ERROR_CONSUMER, Functions.EMPTY_ACTION);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1) {
    blockingSubscribe(paramConsumer, paramConsumer1, Functions.EMPTY_ACTION);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1, Action paramAction) {
    Objects.requireNonNull(paramConsumer, "onSuccess is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    Objects.requireNonNull(paramAction, "onComplete is null");
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((MaybeObserver<? super T>)blockingMultiObserver);
    blockingMultiObserver.blockingConsume(paramConsumer, paramConsumer1, paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> cache() {
    return RxJavaPlugins.onAssembly((Maybe)new MaybeCache(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<U> cast(Class<? extends U> paramClass) {
    Objects.requireNonNull(paramClass, "clazz is null");
    return map(Functions.castFunction(paramClass));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> compose(MaybeTransformer<? super T, ? extends R> paramMaybeTransformer) {
    return wrap(((MaybeTransformer)Objects.<MaybeTransformer>requireNonNull(paramMaybeTransformer, "transformer is null")).apply(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> concatMap(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    return flatMap(paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    return flatMapCompletable(paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> concatMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    return flatMapSingle(paramFunction);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> concatWith(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return concat(this, paramMaybeSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> contains(Object paramObject) {
    Objects.requireNonNull(paramObject, "item is null");
    return RxJavaPlugins.onAssembly((Single)new MaybeContains(this, paramObject));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Long> count() {
    return RxJavaPlugins.onAssembly((Single)new MaybeCount(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> defaultIfEmpty(T paramT) {
    Objects.requireNonNull(paramT, "defaultItem is null");
    return RxJavaPlugins.onAssembly((Single)new MaybeToSingle(this, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<T> delay(long paramLong, TimeUnit paramTimeUnit) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delay(paramLong, paramTimeUnit, paramScheduler, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDelay(this, Math.max(0L, paramLong), paramTimeUnit, paramScheduler, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<T> delay(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), paramBoolean);
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> delay(Publisher<U> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "delayIndicator is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDelayOtherPublisher(this, paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<T> delaySubscription(long paramLong, TimeUnit paramTimeUnit) {
    return delaySubscription(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> delaySubscription(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delaySubscription(Flowable.timer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> delaySubscription(Publisher<U> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "subscriptionIndicator is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDelaySubscriptionOtherPublisher(this, paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> dematerialize(Function<? super T, Notification<R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "selector is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDematerialize(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doAfterSuccess(Consumer<? super T> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onAfterSuccess is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDoAfterSuccess(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doAfterTerminate(Action paramAction) {
    return RxJavaPlugins.onAssembly((Maybe)new MaybePeek(this, Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, Objects.<Action>requireNonNull(paramAction, "onAfterTerminate is null"), Functions.EMPTY_ACTION));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doFinally(Action paramAction) {
    Objects.requireNonNull(paramAction, "onFinally is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDoFinally(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnComplete(Action paramAction) {
    return RxJavaPlugins.onAssembly((Maybe)new MaybePeek(this, Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.emptyConsumer(), Objects.<Action>requireNonNull(paramAction, "onComplete is null"), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnDispose(Action paramAction) {
    return RxJavaPlugins.onAssembly((Maybe)new MaybePeek(this, Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Objects.<Action>requireNonNull(paramAction, "onDispose is null")));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnError(Consumer<? super Throwable> paramConsumer) {
    return RxJavaPlugins.onAssembly((Maybe)new MaybePeek(this, Functions.emptyConsumer(), Functions.emptyConsumer(), Objects.<Consumer>requireNonNull(paramConsumer, "onError is null"), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnEvent(BiConsumer<? super T, ? super Throwable> paramBiConsumer) {
    Objects.requireNonNull(paramBiConsumer, "onEvent is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDoOnEvent(this, paramBiConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnLifecycle(Consumer<? super Disposable> paramConsumer, Action paramAction) {
    Objects.requireNonNull(paramConsumer, "onSubscribe is null");
    Objects.requireNonNull(paramAction, "onDispose is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDoOnLifecycle(this, paramConsumer, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnSubscribe(Consumer<? super Disposable> paramConsumer) {
    return RxJavaPlugins.onAssembly((Maybe)new MaybePeek(this, Objects.<Consumer>requireNonNull(paramConsumer, "onSubscribe is null"), Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnSuccess(Consumer<? super T> paramConsumer) {
    return RxJavaPlugins.onAssembly((Maybe)new MaybePeek(this, Functions.emptyConsumer(), Objects.<Consumer>requireNonNull(paramConsumer, "onSuccess is null"), Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> doOnTerminate(Action paramAction) {
    Objects.requireNonNull(paramAction, "onTerminate is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDoOnTerminate(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> filter(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFilter(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> flatMap(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFlatten(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Maybe<R> flatMap(Function<? super T, ? extends MaybeSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    Objects.requireNonNull(paramBiFunction, "combiner is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFlatMapBiSelector(this, paramFunction, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> flatMap(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction, Function<? super Throwable, ? extends MaybeSource<? extends R>> paramFunction1, Supplier<? extends MaybeSource<? extends R>> paramSupplier) {
    Objects.requireNonNull(paramFunction, "onSuccessMapper is null");
    Objects.requireNonNull(paramFunction1, "onErrorMapper is null");
    Objects.requireNonNull(paramSupplier, "onCompleteSupplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFlatMapNotification(this, paramFunction, paramFunction1, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable flatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Completable)new MaybeFlatMapCompletable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapObservable(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new MaybeFlatMapObservable(this, paramFunction));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Flowable<R> flatMapPublisher(Function<? super T, ? extends Publisher<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Flowable)new MaybeFlatMapPublisher(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> flatMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFlatMapSingle(this, paramFunction));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Flowable<U> flattenAsFlowable(Function<? super T, ? extends Iterable<? extends U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Flowable)new MaybeFlatMapIterableFlowable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<U> flattenAsObservable(Function<? super T, ? extends Iterable<? extends U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new MaybeFlatMapIterableObservable(this, paramFunction));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Flowable<R> flattenStreamAsFlowable(Function<? super T, ? extends Stream<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Flowable)new MaybeFlattenStreamAsFlowable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flattenStreamAsObservable(Function<? super T, ? extends Stream<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new MaybeFlattenStreamAsObservable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> hide() {
    return RxJavaPlugins.onAssembly((Maybe)new MaybeHide(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable ignoreElement() {
    return RxJavaPlugins.onAssembly((Completable)new MaybeIgnoreElementCompletable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> isEmpty() {
    return RxJavaPlugins.onAssembly((Single)new MaybeIsEmptySingle(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> lift(MaybeOperator<? extends R, ? super T> paramMaybeOperator) {
    Objects.requireNonNull(paramMaybeOperator, "lift is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeLift(this, paramMaybeOperator));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> map(Function<? super T, ? extends R> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeMap(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> mapOptional(Function<? super T, Optional<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeMapOptional(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Notification<T>> materialize() {
    return RxJavaPlugins.onAssembly((Single)new MaybeMaterialize(this));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> mergeWith(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return merge(this, paramMaybeSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> observeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeObserveOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<U> ofType(Class<U> paramClass) {
    Objects.requireNonNull(paramClass, "clazz is null");
    return filter(Functions.isInstanceOf(paramClass)).cast(paramClass);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onErrorComplete() {
    return onErrorComplete(Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onErrorComplete(Predicate<? super Throwable> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeOnErrorComplete(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onErrorResumeNext(Function<? super Throwable, ? extends MaybeSource<? extends T>> paramFunction) {
    Objects.requireNonNull(paramFunction, "fallbackSupplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeOnErrorNext(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onErrorResumeWith(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "fallback is null");
    return onErrorResumeNext(Functions.justFunction(paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onErrorReturn(Function<? super Throwable, ? extends T> paramFunction) {
    Objects.requireNonNull(paramFunction, "itemSupplier is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeOnErrorReturn(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onErrorReturnItem(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return onErrorReturn(Functions.justFunction(paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> onTerminateDetach() {
    return RxJavaPlugins.onAssembly((Maybe)new MaybeDetach(this));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> repeat() {
    return repeat(Long.MAX_VALUE);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> repeat(long paramLong) {
    return toFlowable().repeat(paramLong);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> repeatUntil(BooleanSupplier paramBooleanSupplier) {
    return toFlowable().repeatUntil(paramBooleanSupplier);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> repeatWhen(Function<? super Flowable<Object>, ? extends Publisher<?>> paramFunction) {
    return toFlowable().repeatWhen(paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retry() {
    return retry(Long.MAX_VALUE, Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retry(long paramLong) {
    return retry(paramLong, Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retry(long paramLong, Predicate<? super Throwable> paramPredicate) {
    return toFlowable().retry(paramLong, paramPredicate).singleElement();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retry(BiPredicate<? super Integer, ? super Throwable> paramBiPredicate) {
    return toFlowable().retry(paramBiPredicate).singleElement();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retry(Predicate<? super Throwable> paramPredicate) {
    return retry(Long.MAX_VALUE, paramPredicate);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retryUntil(BooleanSupplier paramBooleanSupplier) {
    Objects.requireNonNull(paramBooleanSupplier, "stop is null");
    return retry(Long.MAX_VALUE, Functions.predicateReverseFor(paramBooleanSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> retryWhen(Function<? super Flowable<Throwable>, ? extends Publisher<?>> paramFunction) {
    return toFlowable().retryWhen(paramFunction).singleElement();
  }
  
  @SchedulerSupport("none")
  public final void safeSubscribe(MaybeObserver<? super T> paramMaybeObserver) {
    Objects.requireNonNull(paramMaybeObserver, "observer is null");
    subscribe((MaybeObserver<? super T>)new SafeMaybeObserver(paramMaybeObserver));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> startWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return Flowable.concat(Completable.wrap(paramCompletableSource).toFlowable(), toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> startWith(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return Flowable.concat(wrap(paramMaybeSource).toFlowable(), toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> startWith(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return Flowable.concat(Single.<T>wrap(paramSingleSource).toFlowable(), toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> startWith(Publisher<T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "other is null");
    return toFlowable().startWith(paramPublisher);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWith(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return Observable.<T>wrap(paramObservableSource).concatWith(toObservable());
  }
  
  @SchedulerSupport("none")
  public final Disposable subscribe() {
    return subscribe(Functions.emptyConsumer(), Functions.ON_ERROR_MISSING, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Consumer<? super T> paramConsumer) {
    return subscribe(paramConsumer, Functions.ON_ERROR_MISSING, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1) {
    return subscribe(paramConsumer, paramConsumer1, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1, Action paramAction) {
    Objects.requireNonNull(paramConsumer, "onSuccess is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    Objects.requireNonNull(paramAction, "onComplete is null");
    return (Disposable)subscribeWith(new MaybeCallbackObserver(paramConsumer, paramConsumer1, paramAction));
  }
  
  @SchedulerSupport("none")
  public final void subscribe(MaybeObserver<? super T> paramMaybeObserver) {
    Objects.requireNonNull(paramMaybeObserver, "observer is null");
    paramMaybeObserver = RxJavaPlugins.onSubscribe(this, paramMaybeObserver);
    Objects.requireNonNull(paramMaybeObserver, "The RxJavaPlugins.onSubscribe hook returned a null MaybeObserver. Please check the handler provided to RxJavaPlugins.setOnMaybeSubscribe for invalid null returns. Further reading: https://github.com/ReactiveX/RxJava/wiki/Plugins");
    try {
      return;
    } catch (NullPointerException nullPointerException) {
      throw nullPointerException;
    } finally {
      paramMaybeObserver = null;
      Exceptions.throwIfFatal((Throwable)paramMaybeObserver);
      NullPointerException nullPointerException = new NullPointerException("subscribeActual failed");
      nullPointerException.initCause((Throwable)paramMaybeObserver);
    } 
  }
  
  protected abstract void subscribeActual(MaybeObserver<? super T> paramMaybeObserver);
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> subscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeSubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <E extends MaybeObserver<? super T>> E subscribeWith(E paramE) {
    subscribe((MaybeObserver<? super T>)paramE);
    return paramE;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> switchIfEmpty(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeSwitchIfEmpty(this, paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> switchIfEmpty(SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return RxJavaPlugins.onAssembly((Single)new MaybeSwitchIfEmptySingle(this, paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> takeUntil(MaybeSource<U> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTakeUntilMaybe(this, paramMaybeSource));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> takeUntil(Publisher<U> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "other is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTakeUntilPublisher(this, paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<T> test() {
    TestObserver<T> testObserver = new TestObserver();
    subscribe((MaybeObserver<? super T>)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<T> test(boolean paramBoolean) {
    TestObserver<T> testObserver = new TestObserver();
    if (paramBoolean)
      testObserver.dispose(); 
    subscribe((MaybeObserver<? super T>)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<Timed<T>> timeInterval() {
    return timeInterval(TimeUnit.MILLISECONDS, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<Timed<T>> timeInterval(Scheduler paramScheduler) {
    return timeInterval(TimeUnit.MILLISECONDS, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<Timed<T>> timeInterval(TimeUnit paramTimeUnit) {
    return timeInterval(paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<Timed<T>> timeInterval(TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimeInterval(this, paramTimeUnit, paramScheduler, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<T> timeout(long paramLong, TimeUnit paramTimeUnit) {
    return timeout(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<T> timeout(long paramLong, TimeUnit paramTimeUnit, MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "fallback is null");
    return timeout(paramLong, paramTimeUnit, Schedulers.computation(), paramMaybeSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return timeout(timer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "fallback is null");
    return timeout(timer(paramLong, paramTimeUnit, paramScheduler), paramMaybeSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> timeout(MaybeSource<U> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "timeoutIndicator is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimeoutMaybe(this, paramMaybeSource, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> timeout(MaybeSource<U> paramMaybeSource, MaybeSource<? extends T> paramMaybeSource1) {
    Objects.requireNonNull(paramMaybeSource, "timeoutIndicator is null");
    Objects.requireNonNull(paramMaybeSource1, "fallback is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimeoutMaybe(this, paramMaybeSource, paramMaybeSource1));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> timeout(Publisher<U> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "timeoutIndicator is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimeoutPublisher(this, paramPublisher, null));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Maybe<T> timeout(Publisher<U> paramPublisher, MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramPublisher, "timeoutIndicator is null");
    Objects.requireNonNull(paramMaybeSource, "fallback is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimeoutPublisher(this, paramPublisher, paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<Timed<T>> timestamp() {
    return timestamp(TimeUnit.MILLISECONDS, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<Timed<T>> timestamp(Scheduler paramScheduler) {
    return timestamp(TimeUnit.MILLISECONDS, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Maybe<Timed<T>> timestamp(TimeUnit paramTimeUnit) {
    return timestamp(paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<Timed<T>> timestamp(TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeTimeInterval(this, paramTimeUnit, paramScheduler, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> R to(MaybeConverter<T, ? extends R> paramMaybeConverter) {
    return (R)((MaybeConverter)Objects.<MaybeConverter>requireNonNull(paramMaybeConverter, "converter is null")).apply(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> toCompletionStage() {
    return (CompletionStage<T>)subscribeWith(new CompletionStageConsumer(false, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> toCompletionStage(T paramT) {
    return (CompletionStage<T>)subscribeWith(new CompletionStageConsumer(true, paramT));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> toFlowable() {
    return (this instanceof FuseToFlowable) ? ((FuseToFlowable)this).fuseToFlowable() : RxJavaPlugins.onAssembly((Flowable)new MaybeToFlowable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Future<T> toFuture() {
    return (Future<T>)subscribeWith(new FutureMultiObserver());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> toObservable() {
    return (this instanceof FuseToObservable) ? ((FuseToObservable)this).fuseToObservable() : RxJavaPlugins.onAssembly((Observable)new MaybeToObservable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> toSingle() {
    return RxJavaPlugins.onAssembly((Single)new MaybeToSingle(this, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Maybe<T> unsubscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeUnsubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Maybe<R> zipWith(MaybeSource<? extends U> paramMaybeSource, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return zip(this, paramMaybeSource, paramBiFunction);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Maybe.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */