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
import io.reactivex.rxjava3.internal.fuseable.FuseToMaybe;
import io.reactivex.rxjava3.internal.fuseable.FuseToObservable;
import io.reactivex.rxjava3.internal.jdk8.CompletionStageConsumer;
import io.reactivex.rxjava3.internal.jdk8.SingleFlattenStreamAsFlowable;
import io.reactivex.rxjava3.internal.jdk8.SingleFlattenStreamAsObservable;
import io.reactivex.rxjava3.internal.jdk8.SingleFromCompletionStage;
import io.reactivex.rxjava3.internal.jdk8.SingleMapOptional;
import io.reactivex.rxjava3.internal.observers.BiConsumerSingleObserver;
import io.reactivex.rxjava3.internal.observers.BlockingDisposableMultiObserver;
import io.reactivex.rxjava3.internal.observers.BlockingMultiObserver;
import io.reactivex.rxjava3.internal.observers.ConsumerSingleObserver;
import io.reactivex.rxjava3.internal.observers.FutureMultiObserver;
import io.reactivex.rxjava3.internal.observers.SafeSingleObserver;
import io.reactivex.rxjava3.internal.operators.completable.CompletableFromSingle;
import io.reactivex.rxjava3.internal.operators.completable.CompletableToFlowable;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableFlatMapSinglePublisher;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableSingleSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFilterSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeFromSingle;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeToSingle;
import io.reactivex.rxjava3.internal.operators.mixed.FlowableConcatMapSinglePublisher;
import io.reactivex.rxjava3.internal.operators.mixed.FlowableSwitchMapSinglePublisher;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableConcatMapSingle;
import io.reactivex.rxjava3.internal.operators.mixed.SingleFlatMapObservable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSingleSingle;
import io.reactivex.rxjava3.internal.operators.single.SingleAmb;
import io.reactivex.rxjava3.internal.operators.single.SingleCache;
import io.reactivex.rxjava3.internal.operators.single.SingleContains;
import io.reactivex.rxjava3.internal.operators.single.SingleCreate;
import io.reactivex.rxjava3.internal.operators.single.SingleDefer;
import io.reactivex.rxjava3.internal.operators.single.SingleDelay;
import io.reactivex.rxjava3.internal.operators.single.SingleDelayWithCompletable;
import io.reactivex.rxjava3.internal.operators.single.SingleDelayWithObservable;
import io.reactivex.rxjava3.internal.operators.single.SingleDelayWithPublisher;
import io.reactivex.rxjava3.internal.operators.single.SingleDelayWithSingle;
import io.reactivex.rxjava3.internal.operators.single.SingleDematerialize;
import io.reactivex.rxjava3.internal.operators.single.SingleDetach;
import io.reactivex.rxjava3.internal.operators.single.SingleDoAfterSuccess;
import io.reactivex.rxjava3.internal.operators.single.SingleDoAfterTerminate;
import io.reactivex.rxjava3.internal.operators.single.SingleDoFinally;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnDispose;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnError;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnEvent;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnLifecycle;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnSubscribe;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnSuccess;
import io.reactivex.rxjava3.internal.operators.single.SingleDoOnTerminate;
import io.reactivex.rxjava3.internal.operators.single.SingleEquals;
import io.reactivex.rxjava3.internal.operators.single.SingleError;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMap;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapBiSelector;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapCompletable;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapIterableFlowable;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapIterableObservable;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapMaybe;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapNotification;
import io.reactivex.rxjava3.internal.operators.single.SingleFlatMapPublisher;
import io.reactivex.rxjava3.internal.operators.single.SingleFromCallable;
import io.reactivex.rxjava3.internal.operators.single.SingleFromPublisher;
import io.reactivex.rxjava3.internal.operators.single.SingleFromSupplier;
import io.reactivex.rxjava3.internal.operators.single.SingleFromUnsafeSource;
import io.reactivex.rxjava3.internal.operators.single.SingleHide;
import io.reactivex.rxjava3.internal.operators.single.SingleInternalHelper;
import io.reactivex.rxjava3.internal.operators.single.SingleJust;
import io.reactivex.rxjava3.internal.operators.single.SingleLift;
import io.reactivex.rxjava3.internal.operators.single.SingleMap;
import io.reactivex.rxjava3.internal.operators.single.SingleMaterialize;
import io.reactivex.rxjava3.internal.operators.single.SingleNever;
import io.reactivex.rxjava3.internal.operators.single.SingleObserveOn;
import io.reactivex.rxjava3.internal.operators.single.SingleOnErrorComplete;
import io.reactivex.rxjava3.internal.operators.single.SingleOnErrorReturn;
import io.reactivex.rxjava3.internal.operators.single.SingleResumeNext;
import io.reactivex.rxjava3.internal.operators.single.SingleSubscribeOn;
import io.reactivex.rxjava3.internal.operators.single.SingleTakeUntil;
import io.reactivex.rxjava3.internal.operators.single.SingleTimeInterval;
import io.reactivex.rxjava3.internal.operators.single.SingleTimeout;
import io.reactivex.rxjava3.internal.operators.single.SingleTimer;
import io.reactivex.rxjava3.internal.operators.single.SingleToFlowable;
import io.reactivex.rxjava3.internal.operators.single.SingleToObservable;
import io.reactivex.rxjava3.internal.operators.single.SingleUnsubscribeOn;
import io.reactivex.rxjava3.internal.operators.single.SingleUsing;
import io.reactivex.rxjava3.internal.operators.single.SingleZipArray;
import io.reactivex.rxjava3.internal.operators.single.SingleZipIterable;
import io.reactivex.rxjava3.internal.util.ErrorMode;
import io.reactivex.rxjava3.observers.TestObserver;
import io.reactivex.rxjava3.plugins.RxJavaPlugins;
import io.reactivex.rxjava3.schedulers.Schedulers;
import io.reactivex.rxjava3.schedulers.Timed;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Optional;
import java.util.concurrent.Callable;
import java.util.concurrent.CompletionStage;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;
import org.reactivestreams.Publisher;

public abstract class Single<T> implements SingleSource<T> {
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> amb(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Single)new SingleAmb(null, paramIterable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Single<T> ambArray(SingleSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? error(SingleInternalHelper.emptyThrower()) : ((paramVarArgs.length == 1) ? wrap((SingleSource)paramVarArgs[0]) : RxJavaPlugins.onAssembly((Single)new SingleAmb((SingleSource[])paramVarArgs, null)));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2 }).concatMapSingleDelayError(Functions.identity(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2, SingleSource<? extends T> paramSingleSource3) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    Objects.requireNonNull(paramSingleSource3, "source3 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2, paramSingleSource3 }).concatMapSingleDelayError(Functions.identity(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2, SingleSource<? extends T> paramSingleSource3, SingleSource<? extends T> paramSingleSource4) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    Objects.requireNonNull(paramSingleSource3, "source3 is null");
    Objects.requireNonNull(paramSingleSource4, "source4 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4 }).concatMapSingleDelayError(Functions.identity(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).concatMapSingleDelayError(Functions.identity(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    return concat(paramPublisher, 2);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concat(Publisher<? extends SingleSource<? extends T>> paramPublisher, int paramInt) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "prefetch");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableConcatMapSinglePublisher(paramPublisher, Functions.identity(), ErrorMode.IMMEDIATE, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(ObservableSource<? extends SingleSource<? extends T>> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapSingle(paramObservableSource, Functions.identity(), ErrorMode.IMMEDIATE, 2));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArray(SingleSource<? extends T>... paramVarArgs) {
    return Flowable.<SingleSource<? extends T>>fromArray(paramVarArgs).concatMapSingleDelayError(Functions.identity(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArrayDelayError(SingleSource<? extends T>... paramVarArgs) {
    return Flowable.<SingleSource<? extends T>>fromArray(paramVarArgs).concatMapSingleDelayError(Functions.identity(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArrayEager(SingleSource<? extends T>... paramVarArgs) {
    return Flowable.<SingleSource<? extends T>>fromArray(paramVarArgs).concatMapEager(SingleInternalHelper.toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> concatArrayEagerDelayError(SingleSource<? extends T>... paramVarArgs) {
    return Flowable.<SingleSource<? extends T>>fromArray(paramVarArgs).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatDelayError(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).concatMapSingleDelayError(Functions.identity());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatDelayError(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    return Flowable.<SingleSource<? extends T>>fromPublisher(paramPublisher).concatMapSingleDelayError(Functions.identity());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatDelayError(Publisher<? extends SingleSource<? extends T>> paramPublisher, int paramInt) {
    return Flowable.<SingleSource<? extends T>>fromPublisher(paramPublisher).concatMapSingleDelayError(Functions.identity(), true, paramInt);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), false);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Iterable<? extends SingleSource<? extends T>> paramIterable, int paramInt) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), false, paramInt, 1);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    return Flowable.<SingleSource<? extends T>>fromPublisher(paramPublisher).concatMapEager(SingleInternalHelper.toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEager(Publisher<? extends SingleSource<? extends T>> paramPublisher, int paramInt) {
    return Flowable.<SingleSource<? extends T>>fromPublisher(paramPublisher).concatMapEager(SingleInternalHelper.toFlowable(), paramInt, 1);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Iterable<? extends SingleSource<? extends T>> paramIterable, int paramInt) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), true, paramInt, 1);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    return Flowable.<SingleSource<? extends T>>fromPublisher(paramPublisher).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), true);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> concatEagerDelayError(Publisher<? extends SingleSource<? extends T>> paramPublisher, int paramInt) {
    return Flowable.<SingleSource<? extends T>>fromPublisher(paramPublisher).concatMapEagerDelayError(SingleInternalHelper.toFlowable(), true, paramInt, 1);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> create(SingleOnSubscribe<T> paramSingleOnSubscribe) {
    Objects.requireNonNull(paramSingleOnSubscribe, "source is null");
    return RxJavaPlugins.onAssembly((Single)new SingleCreate(paramSingleOnSubscribe));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> defer(Supplier<? extends SingleSource<? extends T>> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDefer(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> error(Supplier<? extends Throwable> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Single)new SingleError(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> error(Throwable paramThrowable) {
    Objects.requireNonNull(paramThrowable, "throwable is null");
    return error(Functions.justSupplier(paramThrowable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromCallable(Callable<? extends T> paramCallable) {
    Objects.requireNonNull(paramCallable, "callable is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFromCallable(paramCallable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromCompletionStage(CompletionStage<T> paramCompletionStage) {
    Objects.requireNonNull(paramCompletionStage, "stage is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFromCompletionStage(paramCompletionStage));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromFuture(Future<? extends T> paramFuture) {
    return toSingle(Flowable.fromFuture(paramFuture));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromFuture(Future<? extends T> paramFuture, long paramLong, TimeUnit paramTimeUnit) {
    return toSingle(Flowable.fromFuture(paramFuture, paramLong, paramTimeUnit));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromMaybe(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "maybe is null");
    return RxJavaPlugins.onAssembly((Single)new MaybeToSingle(paramMaybeSource, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromMaybe(MaybeSource<T> paramMaybeSource, T paramT) {
    Objects.requireNonNull(paramMaybeSource, "maybe is null");
    Objects.requireNonNull(paramT, "defaultItem is null");
    return RxJavaPlugins.onAssembly((Single)new MaybeToSingle(paramMaybeSource, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromObservable(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "observable is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableSingleSingle(paramObservableSource, null));
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromPublisher(Publisher<? extends T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "publisher is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFromPublisher(paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> fromSupplier(Supplier<? extends T> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFromSupplier(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> just(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return RxJavaPlugins.onAssembly((Single)new SingleJust(paramT));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2 }).flatMapSingle(Functions.identity(), false, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2, SingleSource<? extends T> paramSingleSource3) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    Objects.requireNonNull(paramSingleSource3, "source3 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2, paramSingleSource3 }).flatMapSingle(Functions.identity(), false, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2, SingleSource<? extends T> paramSingleSource3, SingleSource<? extends T> paramSingleSource4) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    Objects.requireNonNull(paramSingleSource3, "source3 is null");
    Objects.requireNonNull(paramSingleSource4, "source4 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4 }).flatMapSingle(Functions.identity(), false, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).flatMapSingle(Functions.identity());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> merge(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableFlatMapSinglePublisher(paramPublisher, Functions.identity(), false, 2147483647));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> merge(SingleSource<? extends SingleSource<? extends T>> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "source is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFlatMap(paramSingleSource, Functions.identity()));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> mergeArray(SingleSource<? extends T>... paramVarArgs) {
    return Flowable.<SingleSource<? extends T>>fromArray(paramVarArgs).flatMapSingle(Functions.identity(), false, Math.max(1, paramVarArgs.length));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Flowable<T> mergeArrayDelayError(SingleSource<? extends T>... paramVarArgs) {
    return Flowable.<SingleSource<? extends T>>fromArray(paramVarArgs).flatMapSingle(Functions.identity(), true, Math.max(1, paramVarArgs.length));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2 }).flatMapSingle(Functions.identity(), true, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2, SingleSource<? extends T> paramSingleSource3) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    Objects.requireNonNull(paramSingleSource3, "source3 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2, paramSingleSource3 }).flatMapSingle(Functions.identity(), true, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2, SingleSource<? extends T> paramSingleSource3, SingleSource<? extends T> paramSingleSource4) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    Objects.requireNonNull(paramSingleSource3, "source3 is null");
    Objects.requireNonNull(paramSingleSource4, "source4 is null");
    return Flowable.<SingleSource>fromArray(new SingleSource[] { paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4 }).flatMapSingle(Functions.identity(), true, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(Iterable<? extends SingleSource<? extends T>> paramIterable) {
    return Flowable.<SingleSource<? extends T>>fromIterable(paramIterable).flatMapSingle(Functions.identity(), true, 2147483647);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> mergeDelayError(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableFlatMapSinglePublisher(paramPublisher, Functions.identity(), true, 2147483647));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> never() {
    return RxJavaPlugins.onAssembly(SingleNever.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(SingleSource<? extends T> paramSingleSource1, SingleSource<? extends T> paramSingleSource2) {
    Objects.requireNonNull(paramSingleSource1, "source1 is null");
    Objects.requireNonNull(paramSingleSource2, "source2 is null");
    return RxJavaPlugins.onAssembly((Single)new SingleEquals(paramSingleSource1, paramSingleSource2));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> switchOnNext(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableSwitchMapSinglePublisher(paramPublisher, Functions.identity(), false));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Flowable<T> switchOnNextDelayError(Publisher<? extends SingleSource<? extends T>> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "sources is null");
    return RxJavaPlugins.onAssembly((Flowable)new FlowableSwitchMapSinglePublisher(paramPublisher, Functions.identity(), true));
  }
  
  private Single<T> timeout0(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleTimeout(this, paramLong, paramTimeUnit, paramScheduler, paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Single<Long> timer(long paramLong, TimeUnit paramTimeUnit) {
    return timer(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Single<Long> timer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleTimer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  private static <T> Single<T> toSingle(Flowable<T> paramFlowable) {
    return RxJavaPlugins.onAssembly((Single)new FlowableSingleSingle(paramFlowable, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> unsafeCreate(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "onSubscribe is null");
    if (!(paramSingleSource instanceof Single))
      return RxJavaPlugins.onAssembly((Single)new SingleFromUnsafeSource(paramSingleSource)); 
    throw new IllegalArgumentException("unsafeCreate(Single) should be upgraded");
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, U> Single<T> using(Supplier<U> paramSupplier, Function<? super U, ? extends SingleSource<? extends T>> paramFunction, Consumer<? super U> paramConsumer) {
    return using(paramSupplier, paramFunction, paramConsumer, true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, U> Single<T> using(Supplier<U> paramSupplier, Function<? super U, ? extends SingleSource<? extends T>> paramFunction, Consumer<? super U> paramConsumer, boolean paramBoolean) {
    Objects.requireNonNull(paramSupplier, "resourceSupplier is null");
    Objects.requireNonNull(paramFunction, "sourceSupplier is null");
    Objects.requireNonNull(paramConsumer, "resourceCleanup is null");
    return RxJavaPlugins.onAssembly((Single)new SingleUsing(paramSupplier, paramFunction, paramConsumer, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<T> wrap(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "source is null");
    return (paramSingleSource instanceof Single) ? RxJavaPlugins.onAssembly((Single)paramSingleSource) : RxJavaPlugins.onAssembly((Single)new SingleFromUnsafeSource(paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, T9, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, SingleSource<? extends T4> paramSingleSource3, SingleSource<? extends T5> paramSingleSource4, SingleSource<? extends T6> paramSingleSource5, SingleSource<? extends T7> paramSingleSource6, SingleSource<? extends T8> paramSingleSource7, SingleSource<? extends T9> paramSingleSource8, Function9<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? super T9, ? extends R> paramFunction9) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramSingleSource3, "source4 is null");
    Objects.requireNonNull(paramSingleSource4, "source5 is null");
    Objects.requireNonNull(paramSingleSource5, "source6 is null");
    Objects.requireNonNull(paramSingleSource6, "source7 is null");
    Objects.requireNonNull(paramSingleSource7, "source8 is null");
    Objects.requireNonNull(paramSingleSource8, "source9 is null");
    Objects.requireNonNull(paramFunction9, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction9), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4, paramSingleSource5, paramSingleSource6, paramSingleSource7, paramSingleSource8 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, SingleSource<? extends T4> paramSingleSource3, SingleSource<? extends T5> paramSingleSource4, SingleSource<? extends T6> paramSingleSource5, SingleSource<? extends T7> paramSingleSource6, SingleSource<? extends T8> paramSingleSource7, Function8<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? extends R> paramFunction8) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramSingleSource3, "source4 is null");
    Objects.requireNonNull(paramSingleSource4, "source5 is null");
    Objects.requireNonNull(paramSingleSource5, "source6 is null");
    Objects.requireNonNull(paramSingleSource6, "source7 is null");
    Objects.requireNonNull(paramSingleSource7, "source8 is null");
    Objects.requireNonNull(paramFunction8, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction8), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4, paramSingleSource5, paramSingleSource6, paramSingleSource7 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, SingleSource<? extends T4> paramSingleSource3, SingleSource<? extends T5> paramSingleSource4, SingleSource<? extends T6> paramSingleSource5, SingleSource<? extends T7> paramSingleSource6, Function7<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? extends R> paramFunction7) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramSingleSource3, "source4 is null");
    Objects.requireNonNull(paramSingleSource4, "source5 is null");
    Objects.requireNonNull(paramSingleSource5, "source6 is null");
    Objects.requireNonNull(paramSingleSource6, "source7 is null");
    Objects.requireNonNull(paramFunction7, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction7), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4, paramSingleSource5, paramSingleSource6 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, SingleSource<? extends T4> paramSingleSource3, SingleSource<? extends T5> paramSingleSource4, SingleSource<? extends T6> paramSingleSource5, Function6<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? extends R> paramFunction6) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramSingleSource3, "source4 is null");
    Objects.requireNonNull(paramSingleSource4, "source5 is null");
    Objects.requireNonNull(paramSingleSource5, "source6 is null");
    Objects.requireNonNull(paramFunction6, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction6), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4, paramSingleSource5 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, SingleSource<? extends T4> paramSingleSource3, SingleSource<? extends T5> paramSingleSource4, Function5<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? extends R> paramFunction5) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramSingleSource3, "source4 is null");
    Objects.requireNonNull(paramSingleSource4, "source5 is null");
    Objects.requireNonNull(paramFunction5, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction5), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2, paramSingleSource3, paramSingleSource4 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, SingleSource<? extends T4> paramSingleSource3, Function4<? super T1, ? super T2, ? super T3, ? super T4, ? extends R> paramFunction4) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramSingleSource3, "source4 is null");
    Objects.requireNonNull(paramFunction4, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction4), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2, paramSingleSource3 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, SingleSource<? extends T3> paramSingleSource2, Function3<? super T1, ? super T2, ? super T3, ? extends R> paramFunction3) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramSingleSource2, "source3 is null");
    Objects.requireNonNull(paramFunction3, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction3), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1, paramSingleSource2 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, R> Single<R> zip(SingleSource<? extends T1> paramSingleSource, SingleSource<? extends T2> paramSingleSource1, BiFunction<? super T1, ? super T2, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramSingleSource, "source1 is null");
    Objects.requireNonNull(paramSingleSource1, "source2 is null");
    Objects.requireNonNull(paramBiFunction, "zipper is null");
    return zipArray(Functions.toFunction(paramBiFunction), (SingleSource<?>[])new SingleSource[] { paramSingleSource, paramSingleSource1 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Single<R> zip(Iterable<? extends SingleSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction) {
    Objects.requireNonNull(paramFunction, "zipper is null");
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Single)new SingleZipIterable(paramIterable, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T, R> Single<R> zipArray(Function<? super Object[], ? extends R> paramFunction, SingleSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramFunction, "zipper is null");
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? error(new NoSuchElementException()) : RxJavaPlugins.onAssembly((Single)new SingleZipArray((SingleSource[])paramVarArgs, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> ambWith(SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return ambArray((SingleSource<? extends T>[])new SingleSource[] { this, paramSingleSource });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingGet() {
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((SingleObserver<? super T>)blockingMultiObserver);
    return (T)blockingMultiObserver.blockingGet();
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe() {
    blockingSubscribe(Functions.emptyConsumer(), Functions.ERROR_CONSUMER);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(SingleObserver<? super T> paramSingleObserver) {
    Objects.requireNonNull(paramSingleObserver, "observer is null");
    BlockingDisposableMultiObserver blockingDisposableMultiObserver = new BlockingDisposableMultiObserver();
    paramSingleObserver.onSubscribe((Disposable)blockingDisposableMultiObserver);
    subscribe((SingleObserver<? super T>)blockingDisposableMultiObserver);
    blockingDisposableMultiObserver.blockingConsume(paramSingleObserver);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer) {
    blockingSubscribe(paramConsumer, Functions.ERROR_CONSUMER);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1) {
    Objects.requireNonNull(paramConsumer, "onSuccess is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    BlockingMultiObserver blockingMultiObserver = new BlockingMultiObserver();
    subscribe((SingleObserver<? super T>)blockingMultiObserver);
    blockingMultiObserver.blockingConsume(paramConsumer, paramConsumer1, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> cache() {
    return RxJavaPlugins.onAssembly((Single)new SingleCache(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Single<U> cast(Class<? extends U> paramClass) {
    Objects.requireNonNull(paramClass, "clazz is null");
    return map(Functions.castFunction(paramClass));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> compose(SingleTransformer<? super T, ? extends R> paramSingleTransformer) {
    return wrap(((SingleTransformer)Objects.<SingleTransformer>requireNonNull(paramSingleTransformer, "transformer is null")).apply(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> concatMap(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFlatMap(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    return flatMapCompletable(paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> concatMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    return flatMapMaybe(paramFunction);
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> concatWith(SingleSource<? extends T> paramSingleSource) {
    return concat(this, paramSingleSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> contains(Object paramObject) {
    return contains(paramObject, ObjectHelper.equalsPredicate());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> contains(Object paramObject, BiPredicate<Object, Object> paramBiPredicate) {
    Objects.requireNonNull(paramObject, "item is null");
    Objects.requireNonNull(paramBiPredicate, "comparer is null");
    return RxJavaPlugins.onAssembly((Single)new SingleContains(this, paramObject, paramBiPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<T> delay(long paramLong, TimeUnit paramTimeUnit) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delay(paramLong, paramTimeUnit, paramScheduler, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDelay(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<T> delay(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<T> delaySubscription(long paramLong, TimeUnit paramTimeUnit) {
    return delaySubscription(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> delaySubscription(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delaySubscription(Observable.timer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> delaySubscription(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "subscriptionIndicator is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDelayWithCompletable(this, paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Single<T> delaySubscription(ObservableSource<U> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "subscriptionIndicator is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDelayWithObservable(this, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Single<T> delaySubscription(SingleSource<U> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "subscriptionIndicator is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDelayWithSingle(this, paramSingleSource));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Single<T> delaySubscription(Publisher<U> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "subscriptionIndicator is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDelayWithPublisher(this, paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> dematerialize(Function<? super T, Notification<R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "selector is null");
    return RxJavaPlugins.onAssembly((Maybe)new SingleDematerialize(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doAfterSuccess(Consumer<? super T> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onAfterSuccess is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoAfterSuccess(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doAfterTerminate(Action paramAction) {
    Objects.requireNonNull(paramAction, "onAfterTerminate is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoAfterTerminate(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doFinally(Action paramAction) {
    Objects.requireNonNull(paramAction, "onFinally is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoFinally(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnDispose(Action paramAction) {
    Objects.requireNonNull(paramAction, "onDispose is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnDispose(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnError(Consumer<? super Throwable> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onError is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnError(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnEvent(BiConsumer<? super T, ? super Throwable> paramBiConsumer) {
    Objects.requireNonNull(paramBiConsumer, "onEvent is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnEvent(this, paramBiConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnLifecycle(Consumer<? super Disposable> paramConsumer, Action paramAction) {
    Objects.requireNonNull(paramConsumer, "onSubscribe is null");
    Objects.requireNonNull(paramAction, "onDispose is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnLifecycle(this, paramConsumer, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnSubscribe(Consumer<? super Disposable> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onSubscribe is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnSubscribe(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnSuccess(Consumer<? super T> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onSuccess is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnSuccess(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> doOnTerminate(Action paramAction) {
    Objects.requireNonNull(paramAction, "onTerminate is null");
    return RxJavaPlugins.onAssembly((Single)new SingleDoOnTerminate(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> filter(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Maybe)new MaybeFilterSingle(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> flatMap(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFlatMap(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Single<R> flatMap(Function<? super T, ? extends SingleSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    Objects.requireNonNull(paramBiFunction, "combiner is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFlatMapBiSelector(this, paramFunction, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> flatMap(Function<? super T, ? extends SingleSource<? extends R>> paramFunction, Function<? super Throwable, ? extends SingleSource<? extends R>> paramFunction1) {
    Objects.requireNonNull(paramFunction, "onSuccessMapper is null");
    Objects.requireNonNull(paramFunction1, "onErrorMapper is null");
    return RxJavaPlugins.onAssembly((Single)new SingleFlatMapNotification(this, paramFunction, paramFunction1));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable flatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Completable)new SingleFlatMapCompletable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> flatMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Maybe)new SingleFlatMapMaybe(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapObservable(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new SingleFlatMapObservable(this, paramFunction));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Flowable<R> flatMapPublisher(Function<? super T, ? extends Publisher<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Flowable)new SingleFlatMapPublisher(this, paramFunction));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Flowable<U> flattenAsFlowable(Function<? super T, ? extends Iterable<? extends U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Flowable)new SingleFlatMapIterableFlowable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<U> flattenAsObservable(Function<? super T, ? extends Iterable<? extends U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new SingleFlatMapIterableObservable(this, paramFunction));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Flowable<R> flattenStreamAsFlowable(Function<? super T, ? extends Stream<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Flowable)new SingleFlattenStreamAsFlowable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flattenStreamAsObservable(Function<? super T, ? extends Stream<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new SingleFlattenStreamAsObservable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> hide() {
    return RxJavaPlugins.onAssembly((Single)new SingleHide(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable ignoreElement() {
    return RxJavaPlugins.onAssembly((Completable)new CompletableFromSingle(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> lift(SingleOperator<? extends R, ? super T> paramSingleOperator) {
    Objects.requireNonNull(paramSingleOperator, "lift is null");
    return RxJavaPlugins.onAssembly((Single)new SingleLift(this, paramSingleOperator));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> map(Function<? super T, ? extends R> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Single)new SingleMap(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Maybe<R> mapOptional(Function<? super T, Optional<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Maybe)new SingleMapOptional(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Notification<T>> materialize() {
    return RxJavaPlugins.onAssembly((Single)new SingleMaterialize(this));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> mergeWith(SingleSource<? extends T> paramSingleSource) {
    return merge(this, paramSingleSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> observeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleObserveOn(this, paramScheduler));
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
    return RxJavaPlugins.onAssembly((Maybe)new SingleOnErrorComplete(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> onErrorResumeNext(Function<? super Throwable, ? extends SingleSource<? extends T>> paramFunction) {
    Objects.requireNonNull(paramFunction, "fallbackSupplier is null");
    return RxJavaPlugins.onAssembly((Single)new SingleResumeNext(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> onErrorResumeWith(SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "fallback is null");
    return onErrorResumeNext(Functions.justFunction(paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> onErrorReturn(Function<Throwable, ? extends T> paramFunction) {
    Objects.requireNonNull(paramFunction, "itemSupplier is null");
    return RxJavaPlugins.onAssembly((Single)new SingleOnErrorReturn(this, paramFunction, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> onErrorReturnItem(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return RxJavaPlugins.onAssembly((Single)new SingleOnErrorReturn(this, null, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> onTerminateDetach() {
    return RxJavaPlugins.onAssembly((Single)new SingleDetach(this));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> repeat() {
    return toFlowable().repeat();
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
  public final Single<T> retry() {
    return toSingle(toFlowable().retry());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> retry(long paramLong) {
    return toSingle(toFlowable().retry(paramLong));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> retry(long paramLong, Predicate<? super Throwable> paramPredicate) {
    return toSingle(toFlowable().retry(paramLong, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> retry(BiPredicate<? super Integer, ? super Throwable> paramBiPredicate) {
    return toSingle(toFlowable().retry(paramBiPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> retry(Predicate<? super Throwable> paramPredicate) {
    return toSingle(toFlowable().retry(paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> retryUntil(BooleanSupplier paramBooleanSupplier) {
    Objects.requireNonNull(paramBooleanSupplier, "stop is null");
    return retry(Long.MAX_VALUE, Functions.predicateReverseFor(paramBooleanSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> retryWhen(Function<? super Flowable<Throwable>, ? extends Publisher<?>> paramFunction) {
    return toSingle(toFlowable().retryWhen(paramFunction));
  }
  
  @SchedulerSupport("none")
  public final void safeSubscribe(SingleObserver<? super T> paramSingleObserver) {
    Objects.requireNonNull(paramSingleObserver, "observer is null");
    subscribe((SingleObserver<? super T>)new SafeSingleObserver(paramSingleObserver));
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
    return Flowable.concat(Maybe.<T>wrap(paramMaybeSource).toFlowable(), toFlowable());
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> startWith(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return Flowable.concat(wrap(paramSingleSource).toFlowable(), toFlowable());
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
    return subscribe(Functions.emptyConsumer(), Functions.ON_ERROR_MISSING);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(BiConsumer<? super T, ? super Throwable> paramBiConsumer) {
    Objects.requireNonNull(paramBiConsumer, "onCallback is null");
    BiConsumerSingleObserver biConsumerSingleObserver = new BiConsumerSingleObserver(paramBiConsumer);
    subscribe((SingleObserver<? super T>)biConsumerSingleObserver);
    return (Disposable)biConsumerSingleObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Consumer<? super T> paramConsumer) {
    return subscribe(paramConsumer, Functions.ON_ERROR_MISSING);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable subscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1) {
    Objects.requireNonNull(paramConsumer, "onSuccess is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    ConsumerSingleObserver consumerSingleObserver = new ConsumerSingleObserver(paramConsumer, paramConsumer1);
    subscribe((SingleObserver<? super T>)consumerSingleObserver);
    return (Disposable)consumerSingleObserver;
  }
  
  @SchedulerSupport("none")
  public final void subscribe(SingleObserver<? super T> paramSingleObserver) {
    Objects.requireNonNull(paramSingleObserver, "observer is null");
    paramSingleObserver = RxJavaPlugins.onSubscribe(this, paramSingleObserver);
    Objects.requireNonNull(paramSingleObserver, "The RxJavaPlugins.onSubscribe hook returned a null SingleObserver. Please check the handler provided to RxJavaPlugins.setOnSingleSubscribe for invalid null returns. Further reading: https://github.com/ReactiveX/RxJava/wiki/Plugins");
    try {
      return;
    } catch (NullPointerException nullPointerException) {
      throw nullPointerException;
    } finally {
      paramSingleObserver = null;
      Exceptions.throwIfFatal((Throwable)paramSingleObserver);
      NullPointerException nullPointerException = new NullPointerException("subscribeActual failed");
      nullPointerException.initCause((Throwable)paramSingleObserver);
    } 
  }
  
  protected abstract void subscribeActual(SingleObserver<? super T> paramSingleObserver);
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> subscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleSubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <E extends SingleObserver<? super T>> E subscribeWith(E paramE) {
    subscribe((SingleObserver<? super T>)paramE);
    return paramE;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> takeUntil(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return takeUntil((Publisher<?>)new CompletableToFlowable(paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <E> Single<T> takeUntil(SingleSource<? extends E> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return takeUntil((Publisher<?>)new SingleToFlowable(paramSingleSource));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <E> Single<T> takeUntil(Publisher<E> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "other is null");
    return RxJavaPlugins.onAssembly((Single)new SingleTakeUntil(this, paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<T> test() {
    TestObserver<T> testObserver = new TestObserver();
    subscribe((SingleObserver<? super T>)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<T> test(boolean paramBoolean) {
    TestObserver<T> testObserver = new TestObserver();
    if (paramBoolean)
      testObserver.dispose(); 
    subscribe((SingleObserver<? super T>)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<Timed<T>> timeInterval() {
    return timeInterval(TimeUnit.MILLISECONDS, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<Timed<T>> timeInterval(Scheduler paramScheduler) {
    return timeInterval(TimeUnit.MILLISECONDS, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<Timed<T>> timeInterval(TimeUnit paramTimeUnit) {
    return timeInterval(paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<Timed<T>> timeInterval(TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleTimeInterval(this, paramTimeUnit, paramScheduler, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<T> timeout(long paramLong, TimeUnit paramTimeUnit) {
    return timeout0(paramLong, paramTimeUnit, Schedulers.computation(), null);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return timeout0(paramLong, paramTimeUnit, paramScheduler, null);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "fallback is null");
    return timeout0(paramLong, paramTimeUnit, paramScheduler, paramSingleSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<T> timeout(long paramLong, TimeUnit paramTimeUnit, SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "fallback is null");
    return timeout0(paramLong, paramTimeUnit, Schedulers.computation(), paramSingleSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<Timed<T>> timestamp() {
    return timestamp(TimeUnit.MILLISECONDS, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<Timed<T>> timestamp(Scheduler paramScheduler) {
    return timestamp(TimeUnit.MILLISECONDS, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Single<Timed<T>> timestamp(TimeUnit paramTimeUnit) {
    return timestamp(paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<Timed<T>> timestamp(TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleTimeInterval(this, paramTimeUnit, paramScheduler, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> R to(SingleConverter<T, ? extends R> paramSingleConverter) {
    return (R)((SingleConverter)Objects.<SingleConverter>requireNonNull(paramSingleConverter, "converter is null")).apply(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> toCompletionStage() {
    return (CompletionStage<T>)subscribeWith(new CompletionStageConsumer(false, null));
  }
  
  @BackpressureSupport(BackpressureKind.FULL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> toFlowable() {
    return (this instanceof FuseToFlowable) ? ((FuseToFlowable)this).fuseToFlowable() : RxJavaPlugins.onAssembly((Flowable)new SingleToFlowable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Future<T> toFuture() {
    return (Future<T>)subscribeWith(new FutureMultiObserver());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> toMaybe() {
    return (this instanceof FuseToMaybe) ? ((FuseToMaybe)this).fuseToMaybe() : RxJavaPlugins.onAssembly((Maybe)new MaybeFromSingle(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> toObservable() {
    return (this instanceof FuseToObservable) ? ((FuseToObservable)this).fuseToObservable() : RxJavaPlugins.onAssembly((Observable)new SingleToObservable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Single<T> unsubscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Single)new SingleUnsubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Single<R> zipWith(SingleSource<U> paramSingleSource, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    return zip(this, paramSingleSource, paramBiFunction);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Single.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */