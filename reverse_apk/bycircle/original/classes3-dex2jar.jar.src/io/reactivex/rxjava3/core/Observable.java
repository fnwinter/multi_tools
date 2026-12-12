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
import io.reactivex.rxjava3.internal.fuseable.ScalarSupplier;
import io.reactivex.rxjava3.internal.jdk8.ObservableCollectWithCollectorSingle;
import io.reactivex.rxjava3.internal.jdk8.ObservableFirstStageObserver;
import io.reactivex.rxjava3.internal.jdk8.ObservableFlatMapStream;
import io.reactivex.rxjava3.internal.jdk8.ObservableFromCompletionStage;
import io.reactivex.rxjava3.internal.jdk8.ObservableFromStream;
import io.reactivex.rxjava3.internal.jdk8.ObservableLastStageObserver;
import io.reactivex.rxjava3.internal.jdk8.ObservableMapOptional;
import io.reactivex.rxjava3.internal.jdk8.ObservableSingleStageObserver;
import io.reactivex.rxjava3.internal.observers.BlockingFirstObserver;
import io.reactivex.rxjava3.internal.observers.BlockingLastObserver;
import io.reactivex.rxjava3.internal.observers.ForEachWhileObserver;
import io.reactivex.rxjava3.internal.observers.FutureObserver;
import io.reactivex.rxjava3.internal.observers.LambdaObserver;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableFromObservable;
import io.reactivex.rxjava3.internal.operators.flowable.FlowableOnBackpressureError;
import io.reactivex.rxjava3.internal.operators.maybe.MaybeToObservable;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableConcatMapCompletable;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableConcatMapMaybe;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableConcatMapSingle;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableSwitchMapCompletable;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableSwitchMapMaybe;
import io.reactivex.rxjava3.internal.operators.mixed.ObservableSwitchMapSingle;
import io.reactivex.rxjava3.internal.operators.observable.BlockingObservableIterable;
import io.reactivex.rxjava3.internal.operators.observable.BlockingObservableLatest;
import io.reactivex.rxjava3.internal.operators.observable.BlockingObservableMostRecent;
import io.reactivex.rxjava3.internal.operators.observable.BlockingObservableNext;
import io.reactivex.rxjava3.internal.operators.observable.ObservableAllSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableAmb;
import io.reactivex.rxjava3.internal.operators.observable.ObservableAnySingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableBlockingSubscribe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableBuffer;
import io.reactivex.rxjava3.internal.operators.observable.ObservableBufferBoundary;
import io.reactivex.rxjava3.internal.operators.observable.ObservableBufferExactBoundary;
import io.reactivex.rxjava3.internal.operators.observable.ObservableBufferTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableCache;
import io.reactivex.rxjava3.internal.operators.observable.ObservableCollectSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableCombineLatest;
import io.reactivex.rxjava3.internal.operators.observable.ObservableConcatMap;
import io.reactivex.rxjava3.internal.operators.observable.ObservableConcatMapEager;
import io.reactivex.rxjava3.internal.operators.observable.ObservableConcatMapScheduler;
import io.reactivex.rxjava3.internal.operators.observable.ObservableConcatWithCompletable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableConcatWithMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableConcatWithSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableCountSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableCreate;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDebounce;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDebounceTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDefer;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDelay;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDelaySubscriptionOther;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDematerialize;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDetach;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDistinct;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDistinctUntilChanged;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDoAfterNext;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDoFinally;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDoOnEach;
import io.reactivex.rxjava3.internal.operators.observable.ObservableDoOnLifecycle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableElementAtMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableElementAtSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableEmpty;
import io.reactivex.rxjava3.internal.operators.observable.ObservableError;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFilter;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFlatMap;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFlatMapCompletableCompletable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFlatMapMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFlatMapSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFlattenIterable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromAction;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromArray;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromCallable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromCompletable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromFuture;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromIterable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromPublisher;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromRunnable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromSupplier;
import io.reactivex.rxjava3.internal.operators.observable.ObservableFromUnsafeSource;
import io.reactivex.rxjava3.internal.operators.observable.ObservableGenerate;
import io.reactivex.rxjava3.internal.operators.observable.ObservableGroupBy;
import io.reactivex.rxjava3.internal.operators.observable.ObservableGroupJoin;
import io.reactivex.rxjava3.internal.operators.observable.ObservableHide;
import io.reactivex.rxjava3.internal.operators.observable.ObservableIgnoreElements;
import io.reactivex.rxjava3.internal.operators.observable.ObservableIgnoreElementsCompletable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableInternalHelper;
import io.reactivex.rxjava3.internal.operators.observable.ObservableInterval;
import io.reactivex.rxjava3.internal.operators.observable.ObservableIntervalRange;
import io.reactivex.rxjava3.internal.operators.observable.ObservableJoin;
import io.reactivex.rxjava3.internal.operators.observable.ObservableJust;
import io.reactivex.rxjava3.internal.operators.observable.ObservableLastMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableLastSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableLift;
import io.reactivex.rxjava3.internal.operators.observable.ObservableMap;
import io.reactivex.rxjava3.internal.operators.observable.ObservableMapNotification;
import io.reactivex.rxjava3.internal.operators.observable.ObservableMaterialize;
import io.reactivex.rxjava3.internal.operators.observable.ObservableMergeWithCompletable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableMergeWithMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableMergeWithSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableNever;
import io.reactivex.rxjava3.internal.operators.observable.ObservableObserveOn;
import io.reactivex.rxjava3.internal.operators.observable.ObservableOnErrorComplete;
import io.reactivex.rxjava3.internal.operators.observable.ObservableOnErrorNext;
import io.reactivex.rxjava3.internal.operators.observable.ObservableOnErrorReturn;
import io.reactivex.rxjava3.internal.operators.observable.ObservablePublish;
import io.reactivex.rxjava3.internal.operators.observable.ObservablePublishSelector;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRange;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRangeLong;
import io.reactivex.rxjava3.internal.operators.observable.ObservableReduceMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableReduceSeedSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableReduceWithSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRepeat;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRepeatUntil;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRepeatWhen;
import io.reactivex.rxjava3.internal.operators.observable.ObservableReplay;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRetryBiPredicate;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRetryPredicate;
import io.reactivex.rxjava3.internal.operators.observable.ObservableRetryWhen;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSampleTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSampleWithObservable;
import io.reactivex.rxjava3.internal.operators.observable.ObservableScalarXMap;
import io.reactivex.rxjava3.internal.operators.observable.ObservableScan;
import io.reactivex.rxjava3.internal.operators.observable.ObservableScanSeed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSequenceEqualSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSerialized;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSingleMaybe;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSingleSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSkip;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSkipLast;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSkipLastTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSkipUntil;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSkipWhile;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSubscribeOn;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSwitchIfEmpty;
import io.reactivex.rxjava3.internal.operators.observable.ObservableSwitchMap;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTake;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTakeLast;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTakeLastOne;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTakeLastTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTakeUntil;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTakeUntilPredicate;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTakeWhile;
import io.reactivex.rxjava3.internal.operators.observable.ObservableThrottleFirstTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableThrottleLatest;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTimeInterval;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTimeout;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTimeoutTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableTimer;
import io.reactivex.rxjava3.internal.operators.observable.ObservableToListSingle;
import io.reactivex.rxjava3.internal.operators.observable.ObservableUnsubscribeOn;
import io.reactivex.rxjava3.internal.operators.observable.ObservableUsing;
import io.reactivex.rxjava3.internal.operators.observable.ObservableWindow;
import io.reactivex.rxjava3.internal.operators.observable.ObservableWindowBoundary;
import io.reactivex.rxjava3.internal.operators.observable.ObservableWindowBoundarySelector;
import io.reactivex.rxjava3.internal.operators.observable.ObservableWindowTimed;
import io.reactivex.rxjava3.internal.operators.observable.ObservableWithLatestFrom;
import io.reactivex.rxjava3.internal.operators.observable.ObservableWithLatestFromMany;
import io.reactivex.rxjava3.internal.operators.observable.ObservableZip;
import io.reactivex.rxjava3.internal.operators.observable.ObservableZipIterable;
import io.reactivex.rxjava3.internal.operators.single.SingleToObservable;
import io.reactivex.rxjava3.internal.util.ArrayListSupplier;
import io.reactivex.rxjava3.internal.util.ErrorMode;
import io.reactivex.rxjava3.internal.util.HashMapSupplier;
import io.reactivex.rxjava3.observables.ConnectableObservable;
import io.reactivex.rxjava3.observables.GroupedObservable;
import io.reactivex.rxjava3.observers.SafeObserver;
import io.reactivex.rxjava3.observers.TestObserver;
import io.reactivex.rxjava3.plugins.RxJavaPlugins;
import io.reactivex.rxjava3.schedulers.Schedulers;
import io.reactivex.rxjava3.schedulers.Timed;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Optional;
import java.util.Spliterators;
import java.util.concurrent.Callable;
import java.util.concurrent.CompletionStage;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collector;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;
import org.reactivestreams.Publisher;

public abstract class Observable<T> implements ObservableSource<T> {
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> amb(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableAmb(null, paramIterable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> ambArray(ObservableSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    int i = paramVarArgs.length;
    return (i == 0) ? empty() : ((i == 1) ? wrap((ObservableSource)paramVarArgs[0]) : RxJavaPlugins.onAssembly((Observable)new ObservableAmb((ObservableSource[])paramVarArgs, null)));
  }
  
  @CheckReturnValue
  public static int bufferSize() {
    return Flowable.bufferSize();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, T9, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, ObservableSource<? extends T7> paramObservableSource6, ObservableSource<? extends T8> paramObservableSource7, ObservableSource<? extends T9> paramObservableSource8, Function9<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? super T9, ? extends R> paramFunction9) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramObservableSource6, "source7 is null");
    Objects.requireNonNull(paramObservableSource7, "source8 is null");
    Objects.requireNonNull(paramObservableSource8, "source9 is null");
    Objects.requireNonNull(paramFunction9, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction9);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5, paramObservableSource6, paramObservableSource7, paramObservableSource8 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, ObservableSource<? extends T7> paramObservableSource6, ObservableSource<? extends T8> paramObservableSource7, Function8<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? extends R> paramFunction8) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramObservableSource6, "source7 is null");
    Objects.requireNonNull(paramObservableSource7, "source8 is null");
    Objects.requireNonNull(paramFunction8, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction8);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5, paramObservableSource6, paramObservableSource7 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, ObservableSource<? extends T7> paramObservableSource6, Function7<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? extends R> paramFunction7) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramObservableSource6, "source7 is null");
    Objects.requireNonNull(paramFunction7, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction7);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5, paramObservableSource6 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, Function6<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? extends R> paramFunction6) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramFunction6, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction6);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, Function5<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? extends R> paramFunction5) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramFunction5, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction5);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, Function4<? super T1, ? super T2, ? super T3, ? super T4, ? extends R> paramFunction4) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramFunction4, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction4);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, Function3<? super T1, ? super T2, ? super T3, ? extends R> paramFunction3) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramFunction3, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramFunction3);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, R> Observable<R> combineLatest(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, BiFunction<? super T1, ? super T2, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramBiFunction, "combiner is null");
    Function<? super Object[], ? extends R> function = Functions.toFunction(paramBiFunction);
    int i = bufferSize();
    return combineLatestArray((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1 }, function, i);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatest(Iterable<? extends ObservableSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction) {
    return combineLatest(paramIterable, paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatest(Iterable<? extends ObservableSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction, int paramInt) {
    Objects.requireNonNull(paramIterable, "sources is null");
    Objects.requireNonNull(paramFunction, "combiner is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableCombineLatest(null, paramIterable, paramFunction, paramInt << 1, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatestArray(ObservableSource<? extends T>[] paramArrayOfObservableSource, Function<? super Object[], ? extends R> paramFunction) {
    return combineLatestArray(paramArrayOfObservableSource, paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatestArray(ObservableSource<? extends T>[] paramArrayOfObservableSource, Function<? super Object[], ? extends R> paramFunction, int paramInt) {
    Objects.requireNonNull(paramArrayOfObservableSource, "sources is null");
    if (paramArrayOfObservableSource.length == 0)
      return empty(); 
    Objects.requireNonNull(paramFunction, "combiner is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableCombineLatest((ObservableSource[])paramArrayOfObservableSource, null, paramFunction, paramInt << 1, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatestArrayDelayError(ObservableSource<? extends T>[] paramArrayOfObservableSource, Function<? super Object[], ? extends R> paramFunction) {
    return combineLatestArrayDelayError(paramArrayOfObservableSource, paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatestArrayDelayError(ObservableSource<? extends T>[] paramArrayOfObservableSource, Function<? super Object[], ? extends R> paramFunction, int paramInt) {
    Objects.requireNonNull(paramArrayOfObservableSource, "sources is null");
    Objects.requireNonNull(paramFunction, "combiner is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return (paramArrayOfObservableSource.length == 0) ? empty() : RxJavaPlugins.onAssembly((Observable)new ObservableCombineLatest((ObservableSource[])paramArrayOfObservableSource, null, paramFunction, paramInt << 1, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatestDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction) {
    return combineLatestDelayError(paramIterable, paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> combineLatestDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction, int paramInt) {
    Objects.requireNonNull(paramIterable, "sources is null");
    Objects.requireNonNull(paramFunction, "combiner is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableCombineLatest(null, paramIterable, paramFunction, paramInt << 1, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    return concat(paramObservableSource, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMap(paramObservableSource, Functions.identity(), paramInt, ErrorMode.IMMEDIATE));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    return concatArray((ObservableSource<? extends T>[])new ObservableSource[] { paramObservableSource1, paramObservableSource2 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, ObservableSource<? extends T> paramObservableSource3) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramObservableSource3, "source3 is null");
    return concatArray((ObservableSource<? extends T>[])new ObservableSource[] { paramObservableSource1, paramObservableSource2, paramObservableSource3 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, ObservableSource<? extends T> paramObservableSource3, ObservableSource<? extends T> paramObservableSource4) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramObservableSource3, "source3 is null");
    Objects.requireNonNull(paramObservableSource4, "source4 is null");
    return concatArray((ObservableSource<? extends T>[])new ObservableSource[] { paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concat(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return fromIterable(paramIterable).concatMapDelayError(Functions.identity(), false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> concatArray(ObservableSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? empty() : ((paramVarArgs.length == 1) ? wrap((ObservableSource)paramVarArgs[0]) : RxJavaPlugins.onAssembly((Observable)new ObservableConcatMap(fromArray(paramVarArgs), Functions.identity(), bufferSize(), ErrorMode.BOUNDARY)));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> concatArrayDelayError(ObservableSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    return (paramVarArgs.length == 0) ? empty() : ((paramVarArgs.length == 1) ? wrap((ObservableSource)paramVarArgs[0]) : concatDelayError(fromArray(paramVarArgs)));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> concatArrayEager(int paramInt1, int paramInt2, ObservableSource<? extends T>... paramVarArgs) {
    return fromArray(paramVarArgs).concatMapEagerDelayError(Functions.identity(), false, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> concatArrayEager(ObservableSource<? extends T>... paramVarArgs) {
    return concatArrayEager(bufferSize(), bufferSize(), paramVarArgs);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> concatArrayEagerDelayError(int paramInt1, int paramInt2, ObservableSource<? extends T>... paramVarArgs) {
    return fromArray(paramVarArgs).concatMapEagerDelayError(Functions.identity(), true, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> concatArrayEagerDelayError(ObservableSource<? extends T>... paramVarArgs) {
    return concatArrayEagerDelayError(bufferSize(), bufferSize(), paramVarArgs);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    return concatDelayError(paramObservableSource, bufferSize(), true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt, boolean paramBoolean) {
    ErrorMode errorMode;
    Objects.requireNonNull(paramObservableSource, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize is null");
    Function function = Functions.identity();
    if (paramBoolean) {
      errorMode = ErrorMode.END;
    } else {
      errorMode = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMap(paramObservableSource, function, paramInt, errorMode));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    Objects.requireNonNull(paramIterable, "sources is null");
    return concatDelayError(fromIterable(paramIterable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEager(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    return concatEager(paramObservableSource, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEager(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt1, int paramInt2) {
    return wrap(paramObservableSource).concatMapEager(Functions.identity(), paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEager(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    return concatEager(paramIterable, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEager(Iterable<? extends ObservableSource<? extends T>> paramIterable, int paramInt1, int paramInt2) {
    return fromIterable(paramIterable).concatMapEagerDelayError(Functions.identity(), false, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEagerDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    return concatEagerDelayError(paramObservableSource, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEagerDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt1, int paramInt2) {
    return wrap(paramObservableSource).concatMapEagerDelayError(Functions.identity(), true, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEagerDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    return concatEagerDelayError(paramIterable, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> concatEagerDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable, int paramInt1, int paramInt2) {
    return fromIterable(paramIterable).concatMapEagerDelayError(Functions.identity(), true, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> create(ObservableOnSubscribe<T> paramObservableOnSubscribe) {
    Objects.requireNonNull(paramObservableOnSubscribe, "source is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableCreate(paramObservableOnSubscribe));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> defer(Supplier<? extends ObservableSource<? extends T>> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDefer(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  private Observable<T> doOnEach(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1, Action paramAction1, Action paramAction2) {
    Objects.requireNonNull(paramConsumer, "onNext is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    Objects.requireNonNull(paramAction1, "onComplete is null");
    Objects.requireNonNull(paramAction2, "onAfterTerminate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDoOnEach(this, paramConsumer, paramConsumer1, paramAction1, paramAction2));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> empty() {
    return RxJavaPlugins.onAssembly(ObservableEmpty.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> error(Supplier<? extends Throwable> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableError(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> error(Throwable paramThrowable) {
    Objects.requireNonNull(paramThrowable, "throwable is null");
    return error(Functions.justSupplier(paramThrowable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromAction(Action paramAction) {
    Objects.requireNonNull(paramAction, "action is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromAction(paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> fromArray(T... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "items is null");
    return (paramVarArgs.length == 0) ? empty() : ((paramVarArgs.length == 1) ? just(paramVarArgs[0]) : RxJavaPlugins.onAssembly((Observable)new ObservableFromArray((Object[])paramVarArgs)));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromCallable(Callable<? extends T> paramCallable) {
    Objects.requireNonNull(paramCallable, "callable is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromCallable(paramCallable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromCompletable(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "completableSource is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromCompletable(paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromCompletionStage(CompletionStage<T> paramCompletionStage) {
    Objects.requireNonNull(paramCompletionStage, "stage is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromCompletionStage(paramCompletionStage));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromFuture(Future<? extends T> paramFuture) {
    Objects.requireNonNull(paramFuture, "future is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromFuture(paramFuture, 0L, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromFuture(Future<? extends T> paramFuture, long paramLong, TimeUnit paramTimeUnit) {
    Objects.requireNonNull(paramFuture, "future is null");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromFuture(paramFuture, paramLong, paramTimeUnit));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromIterable(Iterable<? extends T> paramIterable) {
    Objects.requireNonNull(paramIterable, "source is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromIterable(paramIterable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromMaybe(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "maybe is null");
    return RxJavaPlugins.onAssembly((Observable)new MaybeToObservable(paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromOptional(Optional<T> paramOptional) {
    Objects.requireNonNull(paramOptional, "optional is null");
    return paramOptional.<Observable<T>>map(new Observable$$ExternalSyntheticLambda0()).orElseGet(new Observable$$ExternalSyntheticLambda1());
  }
  
  @BackpressureSupport(BackpressureKind.UNBOUNDED_IN)
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromPublisher(Publisher<? extends T> paramPublisher) {
    Objects.requireNonNull(paramPublisher, "publisher is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromPublisher(paramPublisher));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromRunnable(Runnable paramRunnable) {
    Objects.requireNonNull(paramRunnable, "run is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromRunnable(paramRunnable));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromSingle(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "source is null");
    return RxJavaPlugins.onAssembly((Observable)new SingleToObservable(paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromStream(Stream<T> paramStream) {
    Objects.requireNonNull(paramStream, "stream is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromStream(paramStream));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> fromSupplier(Supplier<? extends T> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "supplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFromSupplier(paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> generate(Consumer<Emitter<T>> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "generator is null");
    return generate(Functions.nullSupplier(), ObservableInternalHelper.simpleGenerator(paramConsumer), Functions.emptyConsumer());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, S> Observable<T> generate(Supplier<S> paramSupplier, BiConsumer<S, Emitter<T>> paramBiConsumer) {
    Objects.requireNonNull(paramBiConsumer, "generator is null");
    return generate(paramSupplier, ObservableInternalHelper.simpleBiGenerator(paramBiConsumer), Functions.emptyConsumer());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, S> Observable<T> generate(Supplier<S> paramSupplier, BiConsumer<S, Emitter<T>> paramBiConsumer, Consumer<? super S> paramConsumer) {
    Objects.requireNonNull(paramBiConsumer, "generator is null");
    return generate(paramSupplier, ObservableInternalHelper.simpleBiGenerator(paramBiConsumer), paramConsumer);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, S> Observable<T> generate(Supplier<S> paramSupplier, BiFunction<S, Emitter<T>, S> paramBiFunction) {
    return generate(paramSupplier, paramBiFunction, Functions.emptyConsumer());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, S> Observable<T> generate(Supplier<S> paramSupplier, BiFunction<S, Emitter<T>, S> paramBiFunction, Consumer<? super S> paramConsumer) {
    Objects.requireNonNull(paramSupplier, "initialState is null");
    Objects.requireNonNull(paramBiFunction, "generator is null");
    Objects.requireNonNull(paramConsumer, "disposeState is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableGenerate(paramSupplier, paramBiFunction, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Observable<Long> interval(long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    return interval(paramLong1, paramLong2, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Observable<Long> interval(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableInterval(Math.max(0L, paramLong1), Math.max(0L, paramLong2), paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Observable<Long> interval(long paramLong, TimeUnit paramTimeUnit) {
    return interval(paramLong, paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Observable<Long> interval(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return interval(paramLong, paramLong, paramTimeUnit, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Observable<Long> intervalRange(long paramLong1, long paramLong2, long paramLong3, long paramLong4, TimeUnit paramTimeUnit) {
    return intervalRange(paramLong1, paramLong2, paramLong3, paramLong4, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Observable<Long> intervalRange(long paramLong1, long paramLong2, long paramLong3, long paramLong4, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    int i = paramLong2 cmp 0L;
    if (i >= 0) {
      if (i == 0)
        return empty().delay(paramLong3, paramTimeUnit, paramScheduler); 
      paramLong2 = paramLong1 + paramLong2 - 1L;
      if (paramLong1 <= 0L || paramLong2 >= 0L) {
        Objects.requireNonNull(paramTimeUnit, "unit is null");
        Objects.requireNonNull(paramScheduler, "scheduler is null");
        return RxJavaPlugins.onAssembly((Observable)new ObservableIntervalRange(paramLong1, paramLong2, Math.max(0L, paramLong3), Math.max(0L, paramLong4), paramTimeUnit, paramScheduler));
      } 
      throw new IllegalArgumentException("Overflow! start + count is bigger than Long.MAX_VALUE");
    } 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramLong2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableJust(paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4, T paramT5) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    Objects.requireNonNull(paramT5, "item5 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4, paramT5 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4, T paramT5, T paramT6) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    Objects.requireNonNull(paramT5, "item5 is null");
    Objects.requireNonNull(paramT6, "item6 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4, paramT5, paramT6 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4, T paramT5, T paramT6, T paramT7) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    Objects.requireNonNull(paramT5, "item5 is null");
    Objects.requireNonNull(paramT6, "item6 is null");
    Objects.requireNonNull(paramT7, "item7 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4, paramT5, paramT6, paramT7 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4, T paramT5, T paramT6, T paramT7, T paramT8) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    Objects.requireNonNull(paramT5, "item5 is null");
    Objects.requireNonNull(paramT6, "item6 is null");
    Objects.requireNonNull(paramT7, "item7 is null");
    Objects.requireNonNull(paramT8, "item8 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4, paramT5, paramT6, paramT7, paramT8 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4, T paramT5, T paramT6, T paramT7, T paramT8, T paramT9) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    Objects.requireNonNull(paramT5, "item5 is null");
    Objects.requireNonNull(paramT6, "item6 is null");
    Objects.requireNonNull(paramT7, "item7 is null");
    Objects.requireNonNull(paramT8, "item8 is null");
    Objects.requireNonNull(paramT9, "item9 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4, paramT5, paramT6, paramT7, paramT8, paramT9 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> just(T paramT1, T paramT2, T paramT3, T paramT4, T paramT5, T paramT6, T paramT7, T paramT8, T paramT9, T paramT10) {
    Objects.requireNonNull(paramT1, "item1 is null");
    Objects.requireNonNull(paramT2, "item2 is null");
    Objects.requireNonNull(paramT3, "item3 is null");
    Objects.requireNonNull(paramT4, "item4 is null");
    Objects.requireNonNull(paramT5, "item5 is null");
    Objects.requireNonNull(paramT6, "item6 is null");
    Objects.requireNonNull(paramT7, "item7 is null");
    Objects.requireNonNull(paramT8, "item8 is null");
    Objects.requireNonNull(paramT9, "item9 is null");
    Objects.requireNonNull(paramT10, "item10 is null");
    return fromArray((T[])new Object[] { paramT1, paramT2, paramT3, paramT4, paramT5, paramT6, paramT7, paramT8, paramT9, paramT10 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMap(paramObservableSource, Functions.identity(), false, 2147483647, bufferSize()));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "maxConcurrency");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMap(paramObservableSource, Functions.identity(), false, paramInt, bufferSize()));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    return fromArray(new ObservableSource[] { paramObservableSource1, paramObservableSource2 }).flatMap(Functions.identity(), false, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, ObservableSource<? extends T> paramObservableSource3) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramObservableSource3, "source3 is null");
    return fromArray(new ObservableSource[] { paramObservableSource1, paramObservableSource2, paramObservableSource3 }).flatMap(Functions.identity(), false, 3);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, ObservableSource<? extends T> paramObservableSource3, ObservableSource<? extends T> paramObservableSource4) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramObservableSource3, "source3 is null");
    Objects.requireNonNull(paramObservableSource4, "source4 is null");
    return fromArray(new ObservableSource[] { paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4 }).flatMap(Functions.identity(), false, 4);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    return fromIterable(paramIterable).flatMap(Functions.identity());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(Iterable<? extends ObservableSource<? extends T>> paramIterable, int paramInt) {
    return fromIterable(paramIterable).flatMap(Functions.identity(), paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> merge(Iterable<? extends ObservableSource<? extends T>> paramIterable, int paramInt1, int paramInt2) {
    return fromIterable(paramIterable).flatMap(Functions.identity(), false, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> mergeArray(int paramInt1, int paramInt2, ObservableSource<? extends T>... paramVarArgs) {
    return fromArray(paramVarArgs).flatMap(Functions.identity(), false, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> mergeArray(ObservableSource<? extends T>... paramVarArgs) {
    return fromArray(paramVarArgs).flatMap(Functions.identity(), paramVarArgs.length);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> mergeArrayDelayError(int paramInt1, int paramInt2, ObservableSource<? extends T>... paramVarArgs) {
    return fromArray(paramVarArgs).flatMap(Functions.identity(), true, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T> Observable<T> mergeArrayDelayError(ObservableSource<? extends T>... paramVarArgs) {
    return fromArray(paramVarArgs).flatMap(Functions.identity(), true, paramVarArgs.length);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMap(paramObservableSource, Functions.identity(), true, 2147483647, bufferSize()));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "maxConcurrency");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMap(paramObservableSource, Functions.identity(), true, paramInt, bufferSize()));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    return fromArray(new ObservableSource[] { paramObservableSource1, paramObservableSource2 }).flatMap(Functions.identity(), true, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, ObservableSource<? extends T> paramObservableSource3) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramObservableSource3, "source3 is null");
    return fromArray(new ObservableSource[] { paramObservableSource1, paramObservableSource2, paramObservableSource3 }).flatMap(Functions.identity(), true, 3);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, ObservableSource<? extends T> paramObservableSource3, ObservableSource<? extends T> paramObservableSource4) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramObservableSource3, "source3 is null");
    Objects.requireNonNull(paramObservableSource4, "source4 is null");
    return fromArray(new ObservableSource[] { paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4 }).flatMap(Functions.identity(), true, 4);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable) {
    return fromIterable(paramIterable).flatMap(Functions.identity(), true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable, int paramInt) {
    return fromIterable(paramIterable).flatMap(Functions.identity(), true, paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> mergeDelayError(Iterable<? extends ObservableSource<? extends T>> paramIterable, int paramInt1, int paramInt2) {
    return fromIterable(paramIterable).flatMap(Functions.identity(), true, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> never() {
    return RxJavaPlugins.onAssembly(ObservableNever.INSTANCE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Observable<Integer> range(int paramInt1, int paramInt2) {
    if (paramInt2 >= 0) {
      if (paramInt2 == 0)
        return empty(); 
      if (paramInt2 == 1)
        return just(Integer.valueOf(paramInt1)); 
      if (paramInt1 + (paramInt2 - 1) <= 2147483647L)
        return RxJavaPlugins.onAssembly((Observable)new ObservableRange(paramInt1, paramInt2)); 
      throw new IllegalArgumentException("Integer overflow");
    } 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static Observable<Long> rangeLong(long paramLong1, long paramLong2) {
    int i = paramLong2 cmp 0L;
    if (i >= 0) {
      if (i == 0)
        return empty(); 
      if (paramLong2 == 1L)
        return just(Long.valueOf(paramLong1)); 
      if (paramLong1 <= 0L || paramLong2 - 1L + paramLong1 >= 0L)
        return RxJavaPlugins.onAssembly((Observable)new ObservableRangeLong(paramLong1, paramLong2)); 
      throw new IllegalArgumentException("Overflow! start + count is bigger than Long.MAX_VALUE");
    } 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramLong2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2) {
    return sequenceEqual(paramObservableSource1, paramObservableSource2, ObjectHelper.equalsPredicate(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, int paramInt) {
    return sequenceEqual(paramObservableSource1, paramObservableSource2, ObjectHelper.equalsPredicate(), paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, BiPredicate<? super T, ? super T> paramBiPredicate) {
    return sequenceEqual(paramObservableSource1, paramObservableSource2, paramBiPredicate, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Single<Boolean> sequenceEqual(ObservableSource<? extends T> paramObservableSource1, ObservableSource<? extends T> paramObservableSource2, BiPredicate<? super T, ? super T> paramBiPredicate, int paramInt) {
    Objects.requireNonNull(paramObservableSource1, "source1 is null");
    Objects.requireNonNull(paramObservableSource2, "source2 is null");
    Objects.requireNonNull(paramBiPredicate, "isEqual is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Single)new ObservableSequenceEqualSingle(paramObservableSource1, paramObservableSource2, paramBiPredicate, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> switchOnNext(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    return switchOnNext(paramObservableSource, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> switchOnNext(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMap(paramObservableSource, Functions.identity(), paramInt, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> switchOnNextDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource) {
    return switchOnNextDelayError(paramObservableSource, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> switchOnNextDelayError(ObservableSource<? extends ObservableSource<? extends T>> paramObservableSource, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMap(paramObservableSource, Functions.identity(), paramInt, true));
  }
  
  private Observable<T> timeout0(long paramLong, TimeUnit paramTimeUnit, ObservableSource<? extends T> paramObservableSource, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTimeoutTimed(this, paramLong, paramTimeUnit, paramScheduler, paramObservableSource));
  }
  
  private <U, V> Observable<T> timeout0(ObservableSource<U> paramObservableSource, Function<? super T, ? extends ObservableSource<V>> paramFunction, ObservableSource<? extends T> paramObservableSource1) {
    Objects.requireNonNull(paramFunction, "itemTimeoutIndicator is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTimeout(this, paramObservableSource, paramFunction, paramObservableSource1));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public static Observable<Long> timer(long paramLong, TimeUnit paramTimeUnit) {
    return timer(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public static Observable<Long> timer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTimer(Math.max(paramLong, 0L), paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> unsafeCreate(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "onSubscribe is null");
    if (!(paramObservableSource instanceof Observable))
      return RxJavaPlugins.onAssembly((Observable)new ObservableFromUnsafeSource(paramObservableSource)); 
    throw new IllegalArgumentException("unsafeCreate(Observable) should be upgraded");
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, D> Observable<T> using(Supplier<? extends D> paramSupplier, Function<? super D, ? extends ObservableSource<? extends T>> paramFunction, Consumer<? super D> paramConsumer) {
    return using(paramSupplier, paramFunction, paramConsumer, true);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, D> Observable<T> using(Supplier<? extends D> paramSupplier, Function<? super D, ? extends ObservableSource<? extends T>> paramFunction, Consumer<? super D> paramConsumer, boolean paramBoolean) {
    Objects.requireNonNull(paramSupplier, "resourceSupplier is null");
    Objects.requireNonNull(paramFunction, "sourceSupplier is null");
    Objects.requireNonNull(paramConsumer, "resourceCleanup is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableUsing(paramSupplier, paramFunction, paramConsumer, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T> Observable<T> wrap(ObservableSource<T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "source is null");
    return (paramObservableSource instanceof Observable) ? RxJavaPlugins.onAssembly((Observable)paramObservableSource) : RxJavaPlugins.onAssembly((Observable)new ObservableFromUnsafeSource(paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, T9, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, ObservableSource<? extends T7> paramObservableSource6, ObservableSource<? extends T8> paramObservableSource7, ObservableSource<? extends T9> paramObservableSource8, Function9<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? super T9, ? extends R> paramFunction9) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramObservableSource6, "source7 is null");
    Objects.requireNonNull(paramObservableSource7, "source8 is null");
    Objects.requireNonNull(paramObservableSource8, "source9 is null");
    Objects.requireNonNull(paramFunction9, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction9), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5, paramObservableSource6, paramObservableSource7, paramObservableSource8 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, T8, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, ObservableSource<? extends T7> paramObservableSource6, ObservableSource<? extends T8> paramObservableSource7, Function8<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? super T8, ? extends R> paramFunction8) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramObservableSource6, "source7 is null");
    Objects.requireNonNull(paramObservableSource7, "source8 is null");
    Objects.requireNonNull(paramFunction8, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction8), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5, paramObservableSource6, paramObservableSource7 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, T7, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, ObservableSource<? extends T7> paramObservableSource6, Function7<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? super T7, ? extends R> paramFunction7) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramObservableSource6, "source7 is null");
    Objects.requireNonNull(paramFunction7, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction7), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5, paramObservableSource6 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, T6, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, ObservableSource<? extends T6> paramObservableSource5, Function6<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? super T6, ? extends R> paramFunction6) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramObservableSource5, "source6 is null");
    Objects.requireNonNull(paramFunction6, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction6), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4, paramObservableSource5 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, T5, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, ObservableSource<? extends T5> paramObservableSource4, Function5<? super T1, ? super T2, ? super T3, ? super T4, ? super T5, ? extends R> paramFunction5) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramObservableSource4, "source5 is null");
    Objects.requireNonNull(paramFunction5, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction5), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3, paramObservableSource4 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, T4, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, ObservableSource<? extends T4> paramObservableSource3, Function4<? super T1, ? super T2, ? super T3, ? super T4, ? extends R> paramFunction4) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramFunction4, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction4), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, T3, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, ObservableSource<? extends T3> paramObservableSource2, Function3<? super T1, ? super T2, ? super T3, ? extends R> paramFunction3) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramFunction3, "zipper is null");
    return zipArray(Functions.toFunction(paramFunction3), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, BiFunction<? super T1, ? super T2, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramBiFunction, "zipper is null");
    return zipArray(Functions.toFunction(paramBiFunction), false, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, BiFunction<? super T1, ? super T2, ? extends R> paramBiFunction, boolean paramBoolean) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramBiFunction, "zipper is null");
    return zipArray(Functions.toFunction(paramBiFunction), paramBoolean, bufferSize(), (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T1, T2, R> Observable<R> zip(ObservableSource<? extends T1> paramObservableSource, ObservableSource<? extends T2> paramObservableSource1, BiFunction<? super T1, ? super T2, ? extends R> paramBiFunction, boolean paramBoolean, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramBiFunction, "zipper is null");
    return zipArray(Functions.toFunction(paramBiFunction), paramBoolean, paramInt, (ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1 });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> zip(Iterable<? extends ObservableSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction) {
    Objects.requireNonNull(paramFunction, "zipper is null");
    Objects.requireNonNull(paramIterable, "sources is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableZip(null, paramIterable, paramFunction, bufferSize(), false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public static <T, R> Observable<R> zip(Iterable<? extends ObservableSource<? extends T>> paramIterable, Function<? super Object[], ? extends R> paramFunction, boolean paramBoolean, int paramInt) {
    Objects.requireNonNull(paramFunction, "zipper is null");
    Objects.requireNonNull(paramIterable, "sources is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableZip(null, paramIterable, paramFunction, paramInt, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public static <T, R> Observable<R> zipArray(Function<? super Object[], ? extends R> paramFunction, boolean paramBoolean, int paramInt, ObservableSource<? extends T>... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs, "sources is null");
    if (paramVarArgs.length == 0)
      return empty(); 
    Objects.requireNonNull(paramFunction, "zipper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableZip((ObservableSource[])paramVarArgs, null, paramFunction, paramInt, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> all(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableAllSingle(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> ambWith(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return ambArray((ObservableSource<? extends T>[])new ObservableSource[] { this, paramObservableSource });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> any(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableAnySingle(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingFirst() {
    BlockingFirstObserver blockingFirstObserver = new BlockingFirstObserver();
    subscribe((Observer<? super T>)blockingFirstObserver);
    Object object = blockingFirstObserver.blockingGet();
    if (object != null)
      return (T)object; 
    throw new NoSuchElementException();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingFirst(T paramT) {
    Objects.requireNonNull(paramT, "defaultItem is null");
    BlockingFirstObserver blockingFirstObserver = new BlockingFirstObserver();
    subscribe((Observer<? super T>)blockingFirstObserver);
    Object object = blockingFirstObserver.blockingGet();
    if (object != null)
      paramT = (T)object; 
    return paramT;
  }
  
  @SchedulerSupport("none")
  public final void blockingForEach(Consumer<? super T> paramConsumer) {
    blockingForEach(paramConsumer, bufferSize());
  }
  
  @SchedulerSupport("none")
  public final void blockingForEach(Consumer<? super T> paramConsumer, int paramInt) {
    Objects.requireNonNull(paramConsumer, "onNext is null");
    Iterator<T> iterator = blockingIterable(paramInt).iterator();
    while (iterator.hasNext()) {
      try {
        paramConsumer.accept(iterator.next());
      } finally {
        paramConsumer = null;
        Exceptions.throwIfFatal((Throwable)paramConsumer);
        ((Disposable)iterator).dispose();
      } 
    } 
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Iterable<T> blockingIterable() {
    return blockingIterable(bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Iterable<T> blockingIterable(int paramInt) {
    ObjectHelper.verifyPositive(paramInt, "capacityHint");
    return (Iterable<T>)new BlockingObservableIterable(this, paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingLast() {
    BlockingLastObserver blockingLastObserver = new BlockingLastObserver();
    subscribe((Observer<? super T>)blockingLastObserver);
    Object object = blockingLastObserver.blockingGet();
    if (object != null)
      return (T)object; 
    throw new NoSuchElementException();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingLast(T paramT) {
    Objects.requireNonNull(paramT, "defaultItem is null");
    BlockingLastObserver blockingLastObserver = new BlockingLastObserver();
    subscribe((Observer<? super T>)blockingLastObserver);
    Object object = blockingLastObserver.blockingGet();
    if (object != null)
      paramT = (T)object; 
    return paramT;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Iterable<T> blockingLatest() {
    return (Iterable<T>)new BlockingObservableLatest(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Iterable<T> blockingMostRecent(T paramT) {
    Objects.requireNonNull(paramT, "initialItem is null");
    return (Iterable<T>)new BlockingObservableMostRecent(this, paramT);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Iterable<T> blockingNext() {
    return (Iterable<T>)new BlockingObservableNext(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingSingle() {
    T t = singleElement().blockingGet();
    if (t != null)
      return t; 
    throw new NoSuchElementException();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final T blockingSingle(T paramT) {
    return single(paramT).blockingGet();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Stream<T> blockingStream() {
    return blockingStream(bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Stream<T> blockingStream(int paramInt) {
    Iterator<T> iterator = blockingIterable(paramInt).iterator();
    Stream<?> stream = StreamSupport.stream(Spliterators.spliteratorUnknownSize(iterator, 0), false);
    Disposable disposable = (Disposable)iterator;
    disposable.getClass();
    return (Stream)stream.onClose(new Flowable$$ExternalSyntheticLambda0(disposable));
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe() {
    ObservableBlockingSubscribe.subscribe(this);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Observer<? super T> paramObserver) {
    Objects.requireNonNull(paramObserver, "observer is null");
    ObservableBlockingSubscribe.subscribe(this, paramObserver);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer) {
    ObservableBlockingSubscribe.subscribe(this, paramConsumer, Functions.ON_ERROR_MISSING, Functions.EMPTY_ACTION);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1) {
    ObservableBlockingSubscribe.subscribe(this, paramConsumer, paramConsumer1, Functions.EMPTY_ACTION);
  }
  
  @SchedulerSupport("none")
  public final void blockingSubscribe(Consumer<? super T> paramConsumer, Consumer<? super Throwable> paramConsumer1, Action paramAction) {
    ObservableBlockingSubscribe.subscribe(this, paramConsumer, paramConsumer1, paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<List<T>> buffer(int paramInt) {
    return buffer(paramInt, paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<List<T>> buffer(int paramInt1, int paramInt2) {
    return buffer(paramInt1, paramInt2, ArrayListSupplier.asSupplier());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U extends Collection<? super T>> Observable<U> buffer(int paramInt1, int paramInt2, Supplier<U> paramSupplier) {
    ObjectHelper.verifyPositive(paramInt1, "count");
    ObjectHelper.verifyPositive(paramInt2, "skip");
    Objects.requireNonNull(paramSupplier, "bufferSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableBuffer(this, paramInt1, paramInt2, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U extends Collection<? super T>> Observable<U> buffer(int paramInt, Supplier<U> paramSupplier) {
    return buffer(paramInt, paramInt, paramSupplier);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<List<T>> buffer(long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    return buffer(paramLong1, paramLong2, paramTimeUnit, Schedulers.computation(), ArrayListSupplier.asSupplier());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<List<T>> buffer(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return buffer(paramLong1, paramLong2, paramTimeUnit, paramScheduler, ArrayListSupplier.asSupplier());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <U extends Collection<? super T>> Observable<U> buffer(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler, Supplier<U> paramSupplier) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    Objects.requireNonNull(paramSupplier, "bufferSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableBufferTimed(this, paramLong1, paramLong2, paramTimeUnit, paramScheduler, paramSupplier, 2147483647, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<List<T>> buffer(long paramLong, TimeUnit paramTimeUnit) {
    return buffer(paramLong, paramTimeUnit, Schedulers.computation(), 2147483647);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<List<T>> buffer(long paramLong, TimeUnit paramTimeUnit, int paramInt) {
    return buffer(paramLong, paramTimeUnit, Schedulers.computation(), paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<List<T>> buffer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return buffer(paramLong, paramTimeUnit, paramScheduler, 2147483647, ArrayListSupplier.asSupplier(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<List<T>> buffer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, int paramInt) {
    return buffer(paramLong, paramTimeUnit, paramScheduler, paramInt, ArrayListSupplier.asSupplier(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <U extends Collection<? super T>> Observable<U> buffer(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, int paramInt, Supplier<U> paramSupplier, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    Objects.requireNonNull(paramSupplier, "bufferSupplier is null");
    ObjectHelper.verifyPositive(paramInt, "count");
    return RxJavaPlugins.onAssembly((Observable)new ObservableBufferTimed(this, paramLong, paramLong, paramTimeUnit, paramScheduler, paramSupplier, paramInt, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <B> Observable<List<T>> buffer(ObservableSource<B> paramObservableSource) {
    return buffer(paramObservableSource, ArrayListSupplier.asSupplier());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <B> Observable<List<T>> buffer(ObservableSource<B> paramObservableSource, int paramInt) {
    ObjectHelper.verifyPositive(paramInt, "initialCapacity");
    return buffer(paramObservableSource, Functions.createArrayList(paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <TOpening, TClosing> Observable<List<T>> buffer(ObservableSource<? extends TOpening> paramObservableSource, Function<? super TOpening, ? extends ObservableSource<? extends TClosing>> paramFunction) {
    return buffer(paramObservableSource, paramFunction, ArrayListSupplier.asSupplier());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <TOpening, TClosing, U extends Collection<? super T>> Observable<U> buffer(ObservableSource<? extends TOpening> paramObservableSource, Function<? super TOpening, ? extends ObservableSource<? extends TClosing>> paramFunction, Supplier<U> paramSupplier) {
    Objects.requireNonNull(paramObservableSource, "openingIndicator is null");
    Objects.requireNonNull(paramFunction, "closingIndicator is null");
    Objects.requireNonNull(paramSupplier, "bufferSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableBufferBoundary(this, paramObservableSource, paramFunction, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <B, U extends Collection<? super T>> Observable<U> buffer(ObservableSource<B> paramObservableSource, Supplier<U> paramSupplier) {
    Objects.requireNonNull(paramObservableSource, "boundaryIndicator is null");
    Objects.requireNonNull(paramSupplier, "bufferSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableBufferExactBoundary(this, paramObservableSource, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> cache() {
    return cacheWithInitialCapacity(16);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> cacheWithInitialCapacity(int paramInt) {
    ObjectHelper.verifyPositive(paramInt, "initialCapacity");
    return RxJavaPlugins.onAssembly((Observable)new ObservableCache(this, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<U> cast(Class<U> paramClass) {
    Objects.requireNonNull(paramClass, "clazz is null");
    return map(Functions.castFunction(paramClass));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Single<U> collect(Supplier<? extends U> paramSupplier, BiConsumer<? super U, ? super T> paramBiConsumer) {
    Objects.requireNonNull(paramSupplier, "initialItemSupplier is null");
    Objects.requireNonNull(paramBiConsumer, "collector is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableCollectSingle(this, paramSupplier, paramBiConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R, A> Single<R> collect(Collector<T, A, R> paramCollector) {
    Objects.requireNonNull(paramCollector, "collector is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableCollectWithCollectorSingle(this, paramCollector));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Single<U> collectInto(U paramU, BiConsumer<? super U, ? super T> paramBiConsumer) {
    Objects.requireNonNull(paramU, "initialItem is null");
    return collect(Functions.justSupplier(paramU), paramBiConsumer);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> compose(ObservableTransformer<? super T, ? extends R> paramObservableTransformer) {
    return wrap(((ObservableTransformer)Objects.<ObservableTransformer>requireNonNull(paramObservableTransformer, "composer is null")).apply(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    return concatMap(paramFunction, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (this instanceof ScalarSupplier) {
      Object object = ((ScalarSupplier)this).get();
      return (object == null) ? empty() : ObservableScalarXMap.scalarXMap(object, paramFunction);
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMap(this, paramFunction, paramInt, ErrorMode.IMMEDIATE));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <R> Observable<R> concatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, int paramInt, Scheduler paramScheduler) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapScheduler(this, paramFunction, paramInt, ErrorMode.IMMEDIATE, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    return concatMapCompletable(paramFunction, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "capacityHint");
    return RxJavaPlugins.onAssembly((Completable)new ObservableConcatMapCompletable(this, paramFunction, ErrorMode.IMMEDIATE, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletableDelayError(Function<? super T, ? extends CompletableSource> paramFunction) {
    return concatMapCompletableDelayError(paramFunction, true, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletableDelayError(Function<? super T, ? extends CompletableSource> paramFunction, boolean paramBoolean) {
    return concatMapCompletableDelayError(paramFunction, paramBoolean, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable concatMapCompletableDelayError(Function<? super T, ? extends CompletableSource> paramFunction, boolean paramBoolean, int paramInt) {
    ErrorMode errorMode;
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (paramBoolean) {
      errorMode = ErrorMode.END;
    } else {
      errorMode = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Completable)new ObservableConcatMapCompletable(this, paramFunction, errorMode, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    return concatMapDelayError(paramFunction, true, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt) {
    Object object;
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (this instanceof ScalarSupplier) {
      object = ((ScalarSupplier)this).get();
      return (object == null) ? empty() : ObservableScalarXMap.scalarXMap(object, paramFunction);
    } 
    if (paramBoolean) {
      object = ErrorMode.END;
    } else {
      object = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMap(this, paramFunction, paramInt, (ErrorMode)object));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <R> Observable<R> concatMapDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt, Scheduler paramScheduler) {
    ErrorMode errorMode;
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    if (paramBoolean) {
      errorMode = ErrorMode.END;
    } else {
      errorMode = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapScheduler(this, paramFunction, paramInt, errorMode, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapEager(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    return concatMapEager(paramFunction, 2147483647, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapEager(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, int paramInt1, int paramInt2) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt1, "maxConcurrency");
    ObjectHelper.verifyPositive(paramInt2, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapEager(this, paramFunction, ErrorMode.IMMEDIATE, paramInt1, paramInt2));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapEagerDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean) {
    return concatMapEagerDelayError(paramFunction, paramBoolean, 2147483647, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapEagerDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt1, int paramInt2) {
    ErrorMode errorMode;
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt1, "maxConcurrency");
    ObjectHelper.verifyPositive(paramInt2, "bufferSize");
    if (paramBoolean) {
      errorMode = ErrorMode.END;
    } else {
      errorMode = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapEager(this, paramFunction, errorMode, paramInt1, paramInt2));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<U> concatMapIterable(Function<? super T, ? extends Iterable<? extends U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlattenIterable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    return concatMapMaybe(paramFunction, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapMaybe(this, paramFunction, ErrorMode.IMMEDIATE, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapMaybeDelayError(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    return concatMapMaybeDelayError(paramFunction, true, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapMaybeDelayError(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction, boolean paramBoolean) {
    return concatMapMaybeDelayError(paramFunction, paramBoolean, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapMaybeDelayError(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt) {
    ErrorMode errorMode;
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (paramBoolean) {
      errorMode = ErrorMode.END;
    } else {
      errorMode = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapMaybe(this, paramFunction, errorMode, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    return concatMapSingle(paramFunction, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapSingle(this, paramFunction, ErrorMode.IMMEDIATE, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapSingleDelayError(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    return concatMapSingleDelayError(paramFunction, true, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapSingleDelayError(Function<? super T, ? extends SingleSource<? extends R>> paramFunction, boolean paramBoolean) {
    return concatMapSingleDelayError(paramFunction, paramBoolean, 2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapSingleDelayError(Function<? super T, ? extends SingleSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt) {
    ErrorMode errorMode;
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (paramBoolean) {
      errorMode = ErrorMode.END;
    } else {
      errorMode = ErrorMode.BOUNDARY;
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatMapSingle(this, paramFunction, errorMode, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> concatMapStream(Function<? super T, ? extends Stream<? extends R>> paramFunction) {
    return flatMapStream(paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> concatWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatWithCompletable(this, paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> concatWith(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatWithMaybe(this, paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> concatWith(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return concat(this, paramObservableSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> concatWith(SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableConcatWithSingle(this, paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> contains(Object paramObject) {
    Objects.requireNonNull(paramObject, "item is null");
    return any(Functions.equalsWith(paramObject));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Long> count() {
    return RxJavaPlugins.onAssembly((Single)new ObservableCountSingle(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> debounce(long paramLong, TimeUnit paramTimeUnit) {
    return debounce(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> debounce(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDebounceTimed(this, paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> debounce(Function<? super T, ? extends ObservableSource<U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "debounceIndicator is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDebounce(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> defaultIfEmpty(T paramT) {
    Objects.requireNonNull(paramT, "defaultItem is null");
    return switchIfEmpty(just(paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> delay(long paramLong, TimeUnit paramTimeUnit) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delay(paramLong, paramTimeUnit, paramScheduler, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> delay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDelay(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> delay(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return delay(paramLong, paramTimeUnit, Schedulers.computation(), paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, V> Observable<T> delay(ObservableSource<U> paramObservableSource, Function<? super T, ? extends ObservableSource<V>> paramFunction) {
    return delaySubscription(paramObservableSource).delay(paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> delay(Function<? super T, ? extends ObservableSource<U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "itemDelayIndicator is null");
    return flatMap(ObservableInternalHelper.itemDelay(paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> delaySubscription(long paramLong, TimeUnit paramTimeUnit) {
    return delaySubscription(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> delaySubscription(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return delaySubscription(timer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> delaySubscription(ObservableSource<U> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "subscriptionIndicator is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDelaySubscriptionOther(this, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> dematerialize(Function<? super T, Notification<R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "selector is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDematerialize(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> distinct() {
    return distinct(Functions.identity(), Functions.createHashSet());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Observable<T> distinct(Function<? super T, K> paramFunction) {
    return distinct(paramFunction, Functions.createHashSet());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Observable<T> distinct(Function<? super T, K> paramFunction, Supplier<? extends Collection<? super K>> paramSupplier) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    Objects.requireNonNull(paramSupplier, "collectionSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDistinct(this, paramFunction, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> distinctUntilChanged() {
    return distinctUntilChanged(Functions.identity());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> distinctUntilChanged(BiPredicate<? super T, ? super T> paramBiPredicate) {
    Objects.requireNonNull(paramBiPredicate, "comparer is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDistinctUntilChanged(this, Functions.identity(), paramBiPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Observable<T> distinctUntilChanged(Function<? super T, K> paramFunction) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDistinctUntilChanged(this, paramFunction, ObjectHelper.equalsPredicate()));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doAfterNext(Consumer<? super T> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onAfterNext is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDoAfterNext(this, paramConsumer));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doAfterTerminate(Action paramAction) {
    Objects.requireNonNull(paramAction, "onAfterTerminate is null");
    return doOnEach(Functions.emptyConsumer(), Functions.emptyConsumer(), Functions.EMPTY_ACTION, paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doFinally(Action paramAction) {
    Objects.requireNonNull(paramAction, "onFinally is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDoFinally(this, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnComplete(Action paramAction) {
    return doOnEach(Functions.emptyConsumer(), Functions.emptyConsumer(), paramAction, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnDispose(Action paramAction) {
    return doOnLifecycle(Functions.emptyConsumer(), paramAction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnEach(Observer<? super T> paramObserver) {
    Objects.requireNonNull(paramObserver, "observer is null");
    return doOnEach(ObservableInternalHelper.observerOnNext(paramObserver), ObservableInternalHelper.observerOnError(paramObserver), ObservableInternalHelper.observerOnComplete(paramObserver), Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnEach(Consumer<? super Notification<T>> paramConsumer) {
    Objects.requireNonNull(paramConsumer, "onNotification is null");
    return doOnEach(Functions.notificationOnNext(paramConsumer), Functions.notificationOnError(paramConsumer), Functions.notificationOnComplete(paramConsumer), Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnError(Consumer<? super Throwable> paramConsumer) {
    return doOnEach(Functions.emptyConsumer(), paramConsumer, Functions.EMPTY_ACTION, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnLifecycle(Consumer<? super Disposable> paramConsumer, Action paramAction) {
    Objects.requireNonNull(paramConsumer, "onSubscribe is null");
    Objects.requireNonNull(paramAction, "onDispose is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableDoOnLifecycle(this, paramConsumer, paramAction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnNext(Consumer<? super T> paramConsumer) {
    return doOnEach(paramConsumer, Functions.emptyConsumer(), Functions.EMPTY_ACTION, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnSubscribe(Consumer<? super Disposable> paramConsumer) {
    return doOnLifecycle(paramConsumer, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> doOnTerminate(Action paramAction) {
    Objects.requireNonNull(paramAction, "onTerminate is null");
    return doOnEach(Functions.emptyConsumer(), Functions.actionConsumer(paramAction), paramAction, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> elementAt(long paramLong) {
    if (paramLong >= 0L)
      return RxJavaPlugins.onAssembly((Maybe)new ObservableElementAtMaybe(this, paramLong)); 
    throw new IndexOutOfBoundsException("index >= 0 required but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> elementAt(long paramLong, T paramT) {
    if (paramLong >= 0L) {
      Objects.requireNonNull(paramT, "defaultItem is null");
      return RxJavaPlugins.onAssembly((Single)new ObservableElementAtSingle(this, paramLong, paramT));
    } 
    throw new IndexOutOfBoundsException("index >= 0 required but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> elementAtOrError(long paramLong) {
    if (paramLong >= 0L)
      return RxJavaPlugins.onAssembly((Single)new ObservableElementAtSingle(this, paramLong, null)); 
    throw new IndexOutOfBoundsException("index >= 0 required but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> filter(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFilter(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> first(T paramT) {
    return elementAt(0L, paramT);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> firstElement() {
    return elementAt(0L);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> firstOrError() {
    return elementAtOrError(0L);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> firstOrErrorStage() {
    return (CompletionStage<T>)subscribeWith(new ObservableFirstStageObserver(false, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> firstStage(T paramT) {
    return (CompletionStage<T>)subscribeWith(new ObservableFirstStageObserver(true, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    return flatMap(paramFunction, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, int paramInt) {
    return flatMap(paramFunction, false, paramInt, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    return flatMap(paramFunction, paramBiFunction, false, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction, int paramInt) {
    return flatMap(paramFunction, paramBiFunction, false, paramInt, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction, boolean paramBoolean) {
    return flatMap(paramFunction, paramBiFunction, paramBoolean, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction, boolean paramBoolean, int paramInt) {
    return flatMap(paramFunction, paramBiFunction, paramBoolean, paramInt, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends R> paramBiFunction, boolean paramBoolean, int paramInt1, int paramInt2) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    Objects.requireNonNull(paramBiFunction, "combiner is null");
    return flatMap(ObservableInternalHelper.flatMapWithCombiner(paramFunction, paramBiFunction), paramBoolean, paramInt1, paramInt2);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, Function<? super Throwable, ? extends ObservableSource<? extends R>> paramFunction1, Supplier<? extends ObservableSource<? extends R>> paramSupplier) {
    Objects.requireNonNull(paramFunction, "onNextMapper is null");
    Objects.requireNonNull(paramFunction1, "onErrorMapper is null");
    Objects.requireNonNull(paramSupplier, "onCompleteSupplier is null");
    return merge((ObservableSource<? extends ObservableSource<? extends R>>)new ObservableMapNotification(this, paramFunction, paramFunction1, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, Function<Throwable, ? extends ObservableSource<? extends R>> paramFunction1, Supplier<? extends ObservableSource<? extends R>> paramSupplier, int paramInt) {
    Objects.requireNonNull(paramFunction, "onNextMapper is null");
    Objects.requireNonNull(paramFunction1, "onErrorMapper is null");
    Objects.requireNonNull(paramSupplier, "onCompleteSupplier is null");
    return merge((ObservableSource<? extends ObservableSource<? extends R>>)new ObservableMapNotification(this, paramFunction, paramFunction1, paramSupplier), paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean) {
    return flatMap(paramFunction, paramBoolean, 2147483647);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt) {
    return flatMap(paramFunction, paramBoolean, paramInt, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, boolean paramBoolean, int paramInt1, int paramInt2) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt1, "maxConcurrency");
    ObjectHelper.verifyPositive(paramInt2, "bufferSize");
    if (this instanceof ScalarSupplier) {
      Object object = ((ScalarSupplier)this).get();
      return (object == null) ? empty() : ObservableScalarXMap.scalarXMap(object, paramFunction);
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMap(this, paramFunction, paramBoolean, paramInt1, paramInt2));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable flatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    return flatMapCompletable(paramFunction, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable flatMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction, boolean paramBoolean) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Completable)new ObservableFlatMapCompletableCompletable(this, paramFunction, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<U> flatMapIterable(Function<? super T, ? extends Iterable<? extends U>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlattenIterable(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, V> Observable<V> flatMapIterable(Function<? super T, ? extends Iterable<? extends U>> paramFunction, BiFunction<? super T, ? super U, ? extends V> paramBiFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    Objects.requireNonNull(paramBiFunction, "combiner is null");
    return flatMap(ObservableInternalHelper.flatMapIntoIterable(paramFunction), paramBiFunction, false, bufferSize(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    return flatMapMaybe(paramFunction, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction, boolean paramBoolean) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMapMaybe(this, paramFunction, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    return flatMapSingle(paramFunction, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction, boolean paramBoolean) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMapSingle(this, paramFunction, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> flatMapStream(Function<? super T, ? extends Stream<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableFlatMapStream(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable forEach(Consumer<? super T> paramConsumer) {
    return subscribe(paramConsumer);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable forEachWhile(Predicate<? super T> paramPredicate) {
    return forEachWhile(paramPredicate, Functions.ON_ERROR_MISSING, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable forEachWhile(Predicate<? super T> paramPredicate, Consumer<? super Throwable> paramConsumer) {
    return forEachWhile(paramPredicate, paramConsumer, Functions.EMPTY_ACTION);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Disposable forEachWhile(Predicate<? super T> paramPredicate, Consumer<? super Throwable> paramConsumer, Action paramAction) {
    Objects.requireNonNull(paramPredicate, "onNext is null");
    Objects.requireNonNull(paramConsumer, "onError is null");
    Objects.requireNonNull(paramAction, "onComplete is null");
    ForEachWhileObserver forEachWhileObserver = new ForEachWhileObserver(paramPredicate, paramConsumer, paramAction);
    subscribe((Observer<? super T>)forEachWhileObserver);
    return (Disposable)forEachWhileObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Observable<GroupedObservable<K, T>> groupBy(Function<? super T, ? extends K> paramFunction) {
    return groupBy(paramFunction, Functions.identity(), false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Observable<GroupedObservable<K, V>> groupBy(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1) {
    return groupBy(paramFunction, paramFunction1, false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Observable<GroupedObservable<K, V>> groupBy(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1, boolean paramBoolean) {
    return groupBy(paramFunction, paramFunction1, paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Observable<GroupedObservable<K, V>> groupBy(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1, boolean paramBoolean, int paramInt) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    Objects.requireNonNull(paramFunction1, "valueSelector is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableGroupBy(this, paramFunction, paramFunction1, paramInt, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Observable<GroupedObservable<K, T>> groupBy(Function<? super T, ? extends K> paramFunction, boolean paramBoolean) {
    return groupBy(paramFunction, Functions.identity(), paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <TRight, TLeftEnd, TRightEnd, R> Observable<R> groupJoin(ObservableSource<? extends TRight> paramObservableSource, Function<? super T, ? extends ObservableSource<TLeftEnd>> paramFunction, Function<? super TRight, ? extends ObservableSource<TRightEnd>> paramFunction1, BiFunction<? super T, ? super Observable<TRight>, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    Objects.requireNonNull(paramFunction, "leftEnd is null");
    Objects.requireNonNull(paramFunction1, "rightEnd is null");
    Objects.requireNonNull(paramBiFunction, "resultSelector is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableGroupJoin(this, paramObservableSource, paramFunction, paramFunction1, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> hide() {
    return RxJavaPlugins.onAssembly((Observable)new ObservableHide(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable ignoreElements() {
    return RxJavaPlugins.onAssembly((Completable)new ObservableIgnoreElementsCompletable(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<Boolean> isEmpty() {
    return all(Functions.alwaysFalse());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <TRight, TLeftEnd, TRightEnd, R> Observable<R> join(ObservableSource<? extends TRight> paramObservableSource, Function<? super T, ? extends ObservableSource<TLeftEnd>> paramFunction, Function<? super TRight, ? extends ObservableSource<TRightEnd>> paramFunction1, BiFunction<? super T, ? super TRight, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    Objects.requireNonNull(paramFunction, "leftEnd is null");
    Objects.requireNonNull(paramFunction1, "rightEnd is null");
    Objects.requireNonNull(paramBiFunction, "resultSelector is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableJoin(this, paramObservableSource, paramFunction, paramFunction1, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> last(T paramT) {
    Objects.requireNonNull(paramT, "defaultItem is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableLastSingle(this, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> lastElement() {
    return RxJavaPlugins.onAssembly((Maybe)new ObservableLastMaybe(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> lastOrError() {
    return RxJavaPlugins.onAssembly((Single)new ObservableLastSingle(this, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> lastOrErrorStage() {
    return (CompletionStage<T>)subscribeWith(new ObservableLastStageObserver(false, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> lastStage(T paramT) {
    return (CompletionStage<T>)subscribeWith(new ObservableLastStageObserver(true, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> lift(ObservableOperator<? extends R, ? super T> paramObservableOperator) {
    Objects.requireNonNull(paramObservableOperator, "lifter is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableLift(this, paramObservableOperator));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> map(Function<? super T, ? extends R> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableMap(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> mapOptional(Function<? super T, Optional<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableMapOptional(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Notification<T>> materialize() {
    return RxJavaPlugins.onAssembly((Observable)new ObservableMaterialize(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> mergeWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableMergeWithCompletable(this, paramCompletableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> mergeWith(MaybeSource<? extends T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableMergeWithMaybe(this, paramMaybeSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> mergeWith(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return merge(this, paramObservableSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> mergeWith(SingleSource<? extends T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableMergeWithSingle(this, paramSingleSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> observeOn(Scheduler paramScheduler) {
    return observeOn(paramScheduler, false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> observeOn(Scheduler paramScheduler, boolean paramBoolean) {
    return observeOn(paramScheduler, paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> observeOn(Scheduler paramScheduler, boolean paramBoolean, int paramInt) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableObserveOn(this, paramScheduler, paramBoolean, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<U> ofType(Class<U> paramClass) {
    Objects.requireNonNull(paramClass, "clazz is null");
    return filter(Functions.isInstanceOf(paramClass)).cast(paramClass);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onErrorComplete() {
    return onErrorComplete(Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onErrorComplete(Predicate<? super Throwable> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableOnErrorComplete(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onErrorResumeNext(Function<? super Throwable, ? extends ObservableSource<? extends T>> paramFunction) {
    Objects.requireNonNull(paramFunction, "fallbackSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableOnErrorNext(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onErrorResumeWith(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "fallback is null");
    return onErrorResumeNext(Functions.justFunction(paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onErrorReturn(Function<? super Throwable, ? extends T> paramFunction) {
    Objects.requireNonNull(paramFunction, "itemSupplier is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableOnErrorReturn(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onErrorReturnItem(T paramT) {
    Objects.requireNonNull(paramT, "item is null");
    return onErrorReturn(Functions.justFunction(paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> onTerminateDetach() {
    return RxJavaPlugins.onAssembly((Observable)new ObservableDetach(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> publish(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "selector is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservablePublishSelector(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final ConnectableObservable<T> publish() {
    return RxJavaPlugins.onAssembly((ConnectableObservable)new ObservablePublish(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> reduce(BiFunction<T, T, T> paramBiFunction) {
    Objects.requireNonNull(paramBiFunction, "reducer is null");
    return RxJavaPlugins.onAssembly((Maybe)new ObservableReduceMaybe(this, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> reduce(R paramR, BiFunction<R, ? super T, R> paramBiFunction) {
    Objects.requireNonNull(paramR, "seed is null");
    Objects.requireNonNull(paramBiFunction, "reducer is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableReduceSeedSingle(this, paramR, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Single<R> reduceWith(Supplier<R> paramSupplier, BiFunction<R, ? super T, R> paramBiFunction) {
    Objects.requireNonNull(paramSupplier, "seedSupplier is null");
    Objects.requireNonNull(paramBiFunction, "reducer is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableReduceWithSingle(this, paramSupplier, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> repeat() {
    return repeat(Long.MAX_VALUE);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> repeat(long paramLong) {
    int i = paramLong cmp 0L;
    if (i >= 0)
      return (i == 0) ? empty() : RxJavaPlugins.onAssembly((Observable)new ObservableRepeat(this, paramLong)); 
    throw new IllegalArgumentException("times >= 0 required but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> repeatUntil(BooleanSupplier paramBooleanSupplier) {
    Objects.requireNonNull(paramBooleanSupplier, "stop is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableRepeatUntil(this, paramBooleanSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> repeatWhen(Function<? super Observable<Object>, ? extends ObservableSource<?>> paramFunction) {
    Objects.requireNonNull(paramFunction, "handler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableRepeatWhen(this, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "selector is null");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "selector is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this, paramInt, false), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, int paramInt, long paramLong, TimeUnit paramTimeUnit) {
    return replay(paramFunction, paramInt, paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, int paramInt, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramFunction, "selector is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this, paramInt, paramLong, paramTimeUnit, paramScheduler, false), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, int paramInt, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramFunction, "selector is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this, paramInt, paramLong, paramTimeUnit, paramScheduler, paramBoolean), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, int paramInt, boolean paramBoolean) {
    Objects.requireNonNull(paramFunction, "selector is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this, paramInt, paramBoolean), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, long paramLong, TimeUnit paramTimeUnit) {
    return replay(paramFunction, paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramFunction, "selector is null");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this, paramLong, paramTimeUnit, paramScheduler, false), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final <R> Observable<R> replay(Function<? super Observable<T>, ? extends ObservableSource<R>> paramFunction, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramFunction, "selector is null");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.multicastSelector(ObservableInternalHelper.replaySupplier(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean), paramFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final ConnectableObservable<T> replay() {
    return ObservableReplay.createFrom(this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final ConnectableObservable<T> replay(int paramInt) {
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return ObservableReplay.create(this, paramInt, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final ConnectableObservable<T> replay(int paramInt, long paramLong, TimeUnit paramTimeUnit) {
    return replay(paramInt, paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final ConnectableObservable<T> replay(int paramInt, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.create(this, paramLong, paramTimeUnit, paramScheduler, paramInt, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final ConnectableObservable<T> replay(int paramInt, long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.create(this, paramLong, paramTimeUnit, paramScheduler, paramInt, paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final ConnectableObservable<T> replay(int paramInt, boolean paramBoolean) {
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return ObservableReplay.create(this, paramInt, paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final ConnectableObservable<T> replay(long paramLong, TimeUnit paramTimeUnit) {
    return replay(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final ConnectableObservable<T> replay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.create(this, paramLong, paramTimeUnit, paramScheduler, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final ConnectableObservable<T> replay(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return ObservableReplay.create(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retry() {
    return retry(Long.MAX_VALUE, Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retry(long paramLong) {
    return retry(paramLong, Functions.alwaysTrue());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retry(long paramLong, Predicate<? super Throwable> paramPredicate) {
    if (paramLong >= 0L) {
      Objects.requireNonNull(paramPredicate, "predicate is null");
      return RxJavaPlugins.onAssembly((Observable)new ObservableRetryPredicate(this, paramLong, paramPredicate));
    } 
    throw new IllegalArgumentException("times >= 0 required but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retry(BiPredicate<? super Integer, ? super Throwable> paramBiPredicate) {
    Objects.requireNonNull(paramBiPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableRetryBiPredicate(this, paramBiPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retry(Predicate<? super Throwable> paramPredicate) {
    return retry(Long.MAX_VALUE, paramPredicate);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retryUntil(BooleanSupplier paramBooleanSupplier) {
    Objects.requireNonNull(paramBooleanSupplier, "stop is null");
    return retry(Long.MAX_VALUE, Functions.predicateReverseFor(paramBooleanSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> retryWhen(Function<? super Observable<Throwable>, ? extends ObservableSource<?>> paramFunction) {
    Objects.requireNonNull(paramFunction, "handler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableRetryWhen(this, paramFunction));
  }
  
  @SchedulerSupport("none")
  public final void safeSubscribe(Observer<? super T> paramObserver) {
    Objects.requireNonNull(paramObserver, "observer is null");
    if (paramObserver instanceof SafeObserver) {
      subscribe(paramObserver);
    } else {
      subscribe((Observer<? super T>)new SafeObserver(paramObserver));
    } 
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> sample(long paramLong, TimeUnit paramTimeUnit) {
    return sample(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> sample(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSampleTimed(this, paramLong, paramTimeUnit, paramScheduler, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> sample(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSampleTimed(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> sample(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return sample(paramLong, paramTimeUnit, Schedulers.computation(), paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> sample(ObservableSource<U> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "sampler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSampleWithObservable(this, paramObservableSource, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> sample(ObservableSource<U> paramObservableSource, boolean paramBoolean) {
    Objects.requireNonNull(paramObservableSource, "sampler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSampleWithObservable(this, paramObservableSource, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> scan(BiFunction<T, T, T> paramBiFunction) {
    Objects.requireNonNull(paramBiFunction, "accumulator is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableScan(this, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> scan(R paramR, BiFunction<R, ? super T, R> paramBiFunction) {
    Objects.requireNonNull(paramR, "initialValue is null");
    return scanWith(Functions.justSupplier(paramR), paramBiFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> scanWith(Supplier<R> paramSupplier, BiFunction<R, ? super T, R> paramBiFunction) {
    Objects.requireNonNull(paramSupplier, "seedSupplier is null");
    Objects.requireNonNull(paramBiFunction, "accumulator is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableScanSeed(this, paramSupplier, paramBiFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> serialize() {
    return RxJavaPlugins.onAssembly((Observable)new ObservableSerialized(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> share() {
    return publish().refCount();
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> single(T paramT) {
    Objects.requireNonNull(paramT, "defaultItem is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableSingleSingle(this, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Maybe<T> singleElement() {
    return RxJavaPlugins.onAssembly((Maybe)new ObservableSingleMaybe(this));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<T> singleOrError() {
    return RxJavaPlugins.onAssembly((Single)new ObservableSingleSingle(this, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> singleOrErrorStage() {
    return (CompletionStage<T>)subscribeWith(new ObservableSingleStageObserver(false, null));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final CompletionStage<T> singleStage(T paramT) {
    return (CompletionStage<T>)subscribeWith(new ObservableSingleStageObserver(true, paramT));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> skip(long paramLong) {
    int i = paramLong cmp 0L;
    if (i >= 0)
      return (i == 0) ? RxJavaPlugins.onAssembly(this) : RxJavaPlugins.onAssembly((Observable)new ObservableSkip(this, paramLong)); 
    throw new IllegalArgumentException("count >= 0 expected but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> skip(long paramLong, TimeUnit paramTimeUnit) {
    return skipUntil(timer(paramLong, paramTimeUnit));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> skip(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return skipUntil(timer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> skipLast(int paramInt) {
    if (paramInt >= 0)
      return (paramInt == 0) ? RxJavaPlugins.onAssembly(this) : RxJavaPlugins.onAssembly((Observable)new ObservableSkipLast(this, paramInt)); 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:trampoline")
  public final Observable<T> skipLast(long paramLong, TimeUnit paramTimeUnit) {
    return skipLast(paramLong, paramTimeUnit, Schedulers.trampoline(), false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> skipLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return skipLast(paramLong, paramTimeUnit, paramScheduler, false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> skipLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    return skipLast(paramLong, paramTimeUnit, paramScheduler, paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> skipLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean, int paramInt) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSkipLastTimed(this, paramLong, paramTimeUnit, paramScheduler, paramInt << 1, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:trampoline")
  public final Observable<T> skipLast(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return skipLast(paramLong, paramTimeUnit, Schedulers.trampoline(), paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> skipUntil(ObservableSource<U> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSkipUntil(this, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> skipWhile(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSkipWhile(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> sorted() {
    return toList().toObservable().map(Functions.listSorter(Functions.naturalComparator())).flatMapIterable(Functions.identity());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> sorted(Comparator<? super T> paramComparator) {
    Objects.requireNonNull(paramComparator, "comparator is null");
    return toList().toObservable().map(Functions.listSorter(paramComparator)).flatMapIterable(Functions.identity());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWith(CompletableSource paramCompletableSource) {
    Objects.requireNonNull(paramCompletableSource, "other is null");
    return concat(Completable.wrap(paramCompletableSource).toObservable(), this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWith(MaybeSource<T> paramMaybeSource) {
    Objects.requireNonNull(paramMaybeSource, "other is null");
    return concat(Maybe.<T>wrap(paramMaybeSource).toObservable(), this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWith(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return concatArray((ObservableSource<? extends T>[])new ObservableSource[] { paramObservableSource, this });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWith(SingleSource<T> paramSingleSource) {
    Objects.requireNonNull(paramSingleSource, "other is null");
    return concat(Single.<T>wrap(paramSingleSource).toObservable(), this);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  @SafeVarargs
  public final Observable<T> startWithArray(T... paramVarArgs) {
    Observable<T> observable = fromArray(paramVarArgs);
    return (observable == empty()) ? RxJavaPlugins.onAssembly(this) : concatArray((ObservableSource<? extends T>[])new ObservableSource[] { observable, this });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWithItem(T paramT) {
    return concatArray((ObservableSource<? extends T>[])new ObservableSource[] { just(paramT), this });
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> startWithIterable(Iterable<? extends T> paramIterable) {
    return concatArray((ObservableSource<? extends T>[])new ObservableSource[] { fromIterable(paramIterable), this });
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
    Objects.requireNonNull(paramConsumer, "onNext is null");
    Objects.requireNonNull(paramConsumer1, "onError is null");
    Objects.requireNonNull(paramAction, "onComplete is null");
    LambdaObserver lambdaObserver = new LambdaObserver(paramConsumer, paramConsumer1, paramAction, Functions.emptyConsumer());
    subscribe((Observer<? super T>)lambdaObserver);
    return (Disposable)lambdaObserver;
  }
  
  @SchedulerSupport("none")
  public final void subscribe(Observer<? super T> paramObserver) {
    Objects.requireNonNull(paramObserver, "observer is null");
    try {
      return;
    } catch (NullPointerException nullPointerException) {
      throw nullPointerException;
    } finally {
      Exception exception = null;
      Exceptions.throwIfFatal(exception);
      RxJavaPlugins.onError(exception);
      NullPointerException nullPointerException = new NullPointerException("Actually not, but can't throw other exceptions due to RS");
      nullPointerException.initCause(exception);
    } 
  }
  
  protected abstract void subscribeActual(Observer<? super T> paramObserver);
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> subscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <E extends Observer<? super T>> E subscribeWith(E paramE) {
    subscribe((Observer<? super T>)paramE);
    return paramE;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> switchIfEmpty(ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchIfEmpty(this, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    return switchMap(paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMap(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (this instanceof ScalarSupplier) {
      Object object = ((ScalarSupplier)this).get();
      return (object == null) ? empty() : ObservableScalarXMap.scalarXMap(object, paramFunction);
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMap(this, paramFunction, paramInt, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable switchMapCompletable(Function<? super T, ? extends CompletableSource> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Completable)new ObservableSwitchMapCompletable(this, paramFunction, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Completable switchMapCompletableDelayError(Function<? super T, ? extends CompletableSource> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Completable)new ObservableSwitchMapCompletable(this, paramFunction, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMapDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction) {
    return switchMapDelayError(paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMapDelayError(Function<? super T, ? extends ObservableSource<? extends R>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (this instanceof ScalarSupplier) {
      Object object = ((ScalarSupplier)this).get();
      return (object == null) ? empty() : ObservableScalarXMap.scalarXMap(object, paramFunction);
    } 
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMap(this, paramFunction, paramInt, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMapMaybe(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMapMaybe(this, paramFunction, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMapMaybeDelayError(Function<? super T, ? extends MaybeSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMapMaybe(this, paramFunction, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMapSingle(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMapSingle(this, paramFunction, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> switchMapSingleDelayError(Function<? super T, ? extends SingleSource<? extends R>> paramFunction) {
    Objects.requireNonNull(paramFunction, "mapper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableSwitchMapSingle(this, paramFunction, true));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> take(long paramLong) {
    if (paramLong >= 0L)
      return RxJavaPlugins.onAssembly((Observable)new ObservableTake(this, paramLong)); 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramLong);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> take(long paramLong, TimeUnit paramTimeUnit) {
    return takeUntil(timer(paramLong, paramTimeUnit));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> take(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return takeUntil(timer(paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> takeLast(int paramInt) {
    if (paramInt >= 0)
      return (paramInt == 0) ? RxJavaPlugins.onAssembly((Observable)new ObservableIgnoreElements(this)) : ((paramInt == 1) ? RxJavaPlugins.onAssembly((Observable)new ObservableTakeLastOne(this)) : RxJavaPlugins.onAssembly((Observable)new ObservableTakeLast(this, paramInt))); 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:trampoline")
  public final Observable<T> takeLast(long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    return takeLast(paramLong1, paramLong2, paramTimeUnit, Schedulers.trampoline(), false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> takeLast(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return takeLast(paramLong1, paramLong2, paramTimeUnit, paramScheduler, false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> takeLast(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean, int paramInt) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    if (paramLong1 >= 0L)
      return RxJavaPlugins.onAssembly((Observable)new ObservableTakeLastTimed(this, paramLong1, paramLong2, paramTimeUnit, paramScheduler, paramInt, paramBoolean)); 
    throw new IllegalArgumentException("count >= 0 required but it was " + paramLong1);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:trampoline")
  public final Observable<T> takeLast(long paramLong, TimeUnit paramTimeUnit) {
    return takeLast(paramLong, paramTimeUnit, Schedulers.trampoline(), false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> takeLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return takeLast(paramLong, paramTimeUnit, paramScheduler, false, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> takeLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    return takeLast(paramLong, paramTimeUnit, paramScheduler, paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> takeLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean, int paramInt) {
    return takeLast(Long.MAX_VALUE, paramLong, paramTimeUnit, paramScheduler, paramBoolean, paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:trampoline")
  public final Observable<T> takeLast(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return takeLast(paramLong, paramTimeUnit, Schedulers.trampoline(), paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U> Observable<T> takeUntil(ObservableSource<U> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTakeUntil(this, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> takeUntil(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "stopPredicate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTakeUntilPredicate(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<T> takeWhile(Predicate<? super T> paramPredicate) {
    Objects.requireNonNull(paramPredicate, "predicate is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTakeWhile(this, paramPredicate));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<T> test() {
    TestObserver<T> testObserver = new TestObserver();
    subscribe((Observer<? super T>)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final TestObserver<T> test(boolean paramBoolean) {
    TestObserver<T> testObserver = new TestObserver();
    if (paramBoolean)
      testObserver.dispose(); 
    subscribe((Observer<? super T>)testObserver);
    return testObserver;
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> throttleFirst(long paramLong, TimeUnit paramTimeUnit) {
    return throttleFirst(paramLong, paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> throttleFirst(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableThrottleFirstTimed(this, paramLong, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> throttleLast(long paramLong, TimeUnit paramTimeUnit) {
    return sample(paramLong, paramTimeUnit);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> throttleLast(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return sample(paramLong, paramTimeUnit, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> throttleLatest(long paramLong, TimeUnit paramTimeUnit) {
    return throttleLatest(paramLong, paramTimeUnit, Schedulers.computation(), false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> throttleLatest(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return throttleLatest(paramLong, paramTimeUnit, paramScheduler, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> throttleLatest(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, boolean paramBoolean) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableThrottleLatest(this, paramLong, paramTimeUnit, paramScheduler, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> throttleLatest(long paramLong, TimeUnit paramTimeUnit, boolean paramBoolean) {
    return throttleLatest(paramLong, paramTimeUnit, Schedulers.computation(), paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> throttleWithTimeout(long paramLong, TimeUnit paramTimeUnit) {
    return debounce(paramLong, paramTimeUnit);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> throttleWithTimeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return debounce(paramLong, paramTimeUnit, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timeInterval() {
    return timeInterval(TimeUnit.MILLISECONDS, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timeInterval(Scheduler paramScheduler) {
    return timeInterval(TimeUnit.MILLISECONDS, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timeInterval(TimeUnit paramTimeUnit) {
    return timeInterval(paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timeInterval(TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableTimeInterval(this, paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> timeout(long paramLong, TimeUnit paramTimeUnit) {
    return timeout0(paramLong, paramTimeUnit, null, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<T> timeout(long paramLong, TimeUnit paramTimeUnit, ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "fallback is null");
    return timeout0(paramLong, paramTimeUnit, paramObservableSource, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return timeout0(paramLong, paramTimeUnit, null, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> timeout(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler, ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "fallback is null");
    return timeout0(paramLong, paramTimeUnit, paramObservableSource, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, V> Observable<T> timeout(ObservableSource<U> paramObservableSource, Function<? super T, ? extends ObservableSource<V>> paramFunction) {
    Objects.requireNonNull(paramObservableSource, "firstTimeoutIndicator is null");
    return timeout0(paramObservableSource, paramFunction, null);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, V> Observable<T> timeout(ObservableSource<U> paramObservableSource, Function<? super T, ? extends ObservableSource<V>> paramFunction, ObservableSource<? extends T> paramObservableSource1) {
    Objects.requireNonNull(paramObservableSource, "firstTimeoutIndicator is null");
    Objects.requireNonNull(paramObservableSource1, "fallback is null");
    return timeout0(paramObservableSource, paramFunction, paramObservableSource1);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <V> Observable<T> timeout(Function<? super T, ? extends ObservableSource<V>> paramFunction) {
    return timeout0(null, paramFunction, null);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <V> Observable<T> timeout(Function<? super T, ? extends ObservableSource<V>> paramFunction, ObservableSource<? extends T> paramObservableSource) {
    Objects.requireNonNull(paramObservableSource, "fallback is null");
    return timeout0(null, paramFunction, paramObservableSource);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timestamp() {
    return timestamp(TimeUnit.MILLISECONDS, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timestamp(Scheduler paramScheduler) {
    return timestamp(TimeUnit.MILLISECONDS, paramScheduler);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timestamp(TimeUnit paramTimeUnit) {
    return timestamp(paramTimeUnit, Schedulers.computation());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Timed<T>> timestamp(TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return map(Functions.timestampWith(paramTimeUnit, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> R to(ObservableConverter<T, ? extends R> paramObservableConverter) {
    return (R)((ObservableConverter)Objects.<ObservableConverter>requireNonNull(paramObservableConverter, "converter is null")).apply(this);
  }
  
  @BackpressureSupport(BackpressureKind.SPECIAL)
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Flowable<T> toFlowable(BackpressureStrategy paramBackpressureStrategy) {
    Objects.requireNonNull(paramBackpressureStrategy, "strategy is null");
    FlowableFromObservable<T> flowableFromObservable = new FlowableFromObservable(this);
    int i = null.$SwitchMap$io$reactivex$rxjava3$core$BackpressureStrategy[paramBackpressureStrategy.ordinal()];
    return (Flowable<T>)((i != 1) ? ((i != 2) ? ((i != 3) ? ((i != 4) ? flowableFromObservable.onBackpressureBuffer() : RxJavaPlugins.onAssembly((Flowable)new FlowableOnBackpressureError((Flowable)flowableFromObservable))) : flowableFromObservable) : flowableFromObservable.onBackpressureLatest()) : flowableFromObservable.onBackpressureDrop());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Future<T> toFuture() {
    return (Future<T>)subscribeWith(new FutureObserver());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<List<T>> toList() {
    return toList(16);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<List<T>> toList(int paramInt) {
    ObjectHelper.verifyPositive(paramInt, "capacityHint");
    return RxJavaPlugins.onAssembly((Single)new ObservableToListSingle(this, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U extends Collection<? super T>> Single<U> toList(Supplier<U> paramSupplier) {
    Objects.requireNonNull(paramSupplier, "collectionSupplier is null");
    return RxJavaPlugins.onAssembly((Single)new ObservableToListSingle(this, paramSupplier));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Single<Map<K, T>> toMap(Function<? super T, ? extends K> paramFunction) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    return collect(HashMapSupplier.asSupplier(), Functions.toMapKeySelector(paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Single<Map<K, V>> toMap(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    Objects.requireNonNull(paramFunction1, "valueSelector is null");
    return collect(HashMapSupplier.asSupplier(), Functions.toMapKeyValueSelector(paramFunction, paramFunction1));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Single<Map<K, V>> toMap(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1, Supplier<? extends Map<K, V>> paramSupplier) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    Objects.requireNonNull(paramFunction1, "valueSelector is null");
    Objects.requireNonNull(paramSupplier, "mapSupplier is null");
    return collect(paramSupplier, Functions.toMapKeyValueSelector(paramFunction, paramFunction1));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K> Single<Map<K, Collection<T>>> toMultimap(Function<? super T, ? extends K> paramFunction) {
    return toMultimap(paramFunction, Functions.identity(), HashMapSupplier.asSupplier(), ArrayListSupplier.asFunction());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Single<Map<K, Collection<V>>> toMultimap(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1) {
    return toMultimap(paramFunction, paramFunction1, HashMapSupplier.asSupplier(), ArrayListSupplier.asFunction());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Single<Map<K, Collection<V>>> toMultimap(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1, Supplier<Map<K, Collection<V>>> paramSupplier) {
    return toMultimap(paramFunction, paramFunction1, paramSupplier, ArrayListSupplier.asFunction());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <K, V> Single<Map<K, Collection<V>>> toMultimap(Function<? super T, ? extends K> paramFunction, Function<? super T, ? extends V> paramFunction1, Supplier<? extends Map<K, Collection<V>>> paramSupplier, Function<? super K, ? extends Collection<? super V>> paramFunction2) {
    Objects.requireNonNull(paramFunction, "keySelector is null");
    Objects.requireNonNull(paramFunction1, "valueSelector is null");
    Objects.requireNonNull(paramSupplier, "mapSupplier is null");
    Objects.requireNonNull(paramFunction2, "collectionFactory is null");
    return collect(paramSupplier, Functions.toMultimapKeyValueSelector(paramFunction, paramFunction1, paramFunction2));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<List<T>> toSortedList() {
    return toSortedList(Functions.naturalComparator());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<List<T>> toSortedList(int paramInt) {
    return toSortedList(Functions.naturalComparator(), paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<List<T>> toSortedList(Comparator<? super T> paramComparator) {
    Objects.requireNonNull(paramComparator, "comparator is null");
    return toList().map(Functions.listSorter(paramComparator));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Single<List<T>> toSortedList(Comparator<? super T> paramComparator, int paramInt) {
    Objects.requireNonNull(paramComparator, "comparator is null");
    return toList(paramInt).map(Functions.listSorter(paramComparator));
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<T> unsubscribeOn(Scheduler paramScheduler) {
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableUnsubscribeOn(this, paramScheduler));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Observable<T>> window(long paramLong) {
    return window(paramLong, paramLong, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Observable<T>> window(long paramLong1, long paramLong2) {
    return window(paramLong1, paramLong2, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final Observable<Observable<T>> window(long paramLong1, long paramLong2, int paramInt) {
    ObjectHelper.verifyPositive(paramLong1, "count");
    ObjectHelper.verifyPositive(paramLong2, "skip");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWindow(this, paramLong1, paramLong2, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<Observable<T>> window(long paramLong1, long paramLong2, TimeUnit paramTimeUnit) {
    return window(paramLong1, paramLong2, paramTimeUnit, Schedulers.computation(), bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<Observable<T>> window(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return window(paramLong1, paramLong2, paramTimeUnit, paramScheduler, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<Observable<T>> window(long paramLong1, long paramLong2, TimeUnit paramTimeUnit, Scheduler paramScheduler, int paramInt) {
    ObjectHelper.verifyPositive(paramLong1, "timespan");
    ObjectHelper.verifyPositive(paramLong2, "timeskip");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWindowTimed(this, paramLong1, paramLong2, paramTimeUnit, paramScheduler, Long.MAX_VALUE, paramInt, false));
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<Observable<T>> window(long paramLong, TimeUnit paramTimeUnit) {
    return window(paramLong, paramTimeUnit, Schedulers.computation(), Long.MAX_VALUE, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<Observable<T>> window(long paramLong1, TimeUnit paramTimeUnit, long paramLong2) {
    return window(paramLong1, paramTimeUnit, Schedulers.computation(), paramLong2, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("io.reactivex:computation")
  public final Observable<Observable<T>> window(long paramLong1, TimeUnit paramTimeUnit, long paramLong2, boolean paramBoolean) {
    return window(paramLong1, paramTimeUnit, Schedulers.computation(), paramLong2, paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<Observable<T>> window(long paramLong, TimeUnit paramTimeUnit, Scheduler paramScheduler) {
    return window(paramLong, paramTimeUnit, paramScheduler, Long.MAX_VALUE, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<Observable<T>> window(long paramLong1, TimeUnit paramTimeUnit, Scheduler paramScheduler, long paramLong2) {
    return window(paramLong1, paramTimeUnit, paramScheduler, paramLong2, false);
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<Observable<T>> window(long paramLong1, TimeUnit paramTimeUnit, Scheduler paramScheduler, long paramLong2, boolean paramBoolean) {
    return window(paramLong1, paramTimeUnit, paramScheduler, paramLong2, paramBoolean, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("custom")
  public final Observable<Observable<T>> window(long paramLong1, TimeUnit paramTimeUnit, Scheduler paramScheduler, long paramLong2, boolean paramBoolean, int paramInt) {
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    Objects.requireNonNull(paramScheduler, "scheduler is null");
    Objects.requireNonNull(paramTimeUnit, "unit is null");
    ObjectHelper.verifyPositive(paramLong2, "count");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWindowTimed(this, paramLong1, paramLong1, paramTimeUnit, paramScheduler, paramLong2, paramInt, paramBoolean));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <B> Observable<Observable<T>> window(ObservableSource<B> paramObservableSource) {
    return window(paramObservableSource, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <B> Observable<Observable<T>> window(ObservableSource<B> paramObservableSource, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "boundaryIndicator is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWindowBoundary(this, paramObservableSource, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, V> Observable<Observable<T>> window(ObservableSource<U> paramObservableSource, Function<? super U, ? extends ObservableSource<V>> paramFunction) {
    return window(paramObservableSource, paramFunction, bufferSize());
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, V> Observable<Observable<T>> window(ObservableSource<U> paramObservableSource, Function<? super U, ? extends ObservableSource<V>> paramFunction, int paramInt) {
    Objects.requireNonNull(paramObservableSource, "openingIndicator is null");
    Objects.requireNonNull(paramFunction, "closingIndicator is null");
    ObjectHelper.verifyPositive(paramInt, "bufferSize");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWindowBoundarySelector(this, paramObservableSource, paramFunction, paramInt));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T1, T2, T3, T4, R> Observable<R> withLatestFrom(ObservableSource<T1> paramObservableSource, ObservableSource<T2> paramObservableSource1, ObservableSource<T3> paramObservableSource2, ObservableSource<T4> paramObservableSource3, Function5<? super T, ? super T1, ? super T2, ? super T3, ? super T4, R> paramFunction5) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramObservableSource3, "source4 is null");
    Objects.requireNonNull(paramFunction5, "combiner is null");
    Function<? super Object[], R> function = Functions.toFunction(paramFunction5);
    return withLatestFrom((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2, paramObservableSource3 }, function);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T1, T2, T3, R> Observable<R> withLatestFrom(ObservableSource<T1> paramObservableSource, ObservableSource<T2> paramObservableSource1, ObservableSource<T3> paramObservableSource2, Function4<? super T, ? super T1, ? super T2, ? super T3, R> paramFunction4) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramObservableSource2, "source3 is null");
    Objects.requireNonNull(paramFunction4, "combiner is null");
    Function<? super Object[], R> function = Functions.toFunction(paramFunction4);
    return withLatestFrom((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1, paramObservableSource2 }, function);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <T1, T2, R> Observable<R> withLatestFrom(ObservableSource<T1> paramObservableSource, ObservableSource<T2> paramObservableSource1, Function3<? super T, ? super T1, ? super T2, R> paramFunction3) {
    Objects.requireNonNull(paramObservableSource, "source1 is null");
    Objects.requireNonNull(paramObservableSource1, "source2 is null");
    Objects.requireNonNull(paramFunction3, "combiner is null");
    Function<? super Object[], R> function = Functions.toFunction(paramFunction3);
    return withLatestFrom((ObservableSource<?>[])new ObservableSource[] { paramObservableSource, paramObservableSource1 }, function);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> withLatestFrom(ObservableSource<? extends U> paramObservableSource, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    Objects.requireNonNull(paramBiFunction, "combiner is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWithLatestFrom(this, paramBiFunction, paramObservableSource));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> withLatestFrom(Iterable<? extends ObservableSource<?>> paramIterable, Function<? super Object[], R> paramFunction) {
    Objects.requireNonNull(paramIterable, "others is null");
    Objects.requireNonNull(paramFunction, "combiner is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWithLatestFromMany(this, paramIterable, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <R> Observable<R> withLatestFrom(ObservableSource<?>[] paramArrayOfObservableSource, Function<? super Object[], R> paramFunction) {
    Objects.requireNonNull(paramArrayOfObservableSource, "others is null");
    Objects.requireNonNull(paramFunction, "combiner is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableWithLatestFromMany(this, (ObservableSource[])paramArrayOfObservableSource, paramFunction));
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> zipWith(ObservableSource<? extends U> paramObservableSource, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramObservableSource, "other is null");
    return zip(this, paramObservableSource, paramBiFunction);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> zipWith(ObservableSource<? extends U> paramObservableSource, BiFunction<? super T, ? super U, ? extends R> paramBiFunction, boolean paramBoolean) {
    return zip(this, paramObservableSource, paramBiFunction, paramBoolean);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> zipWith(ObservableSource<? extends U> paramObservableSource, BiFunction<? super T, ? super U, ? extends R> paramBiFunction, boolean paramBoolean, int paramInt) {
    return zip(this, paramObservableSource, paramBiFunction, paramBoolean, paramInt);
  }
  
  @CheckReturnValue
  @SchedulerSupport("none")
  public final <U, R> Observable<R> zipWith(Iterable<U> paramIterable, BiFunction<? super T, ? super U, ? extends R> paramBiFunction) {
    Objects.requireNonNull(paramIterable, "other is null");
    Objects.requireNonNull(paramBiFunction, "zipper is null");
    return RxJavaPlugins.onAssembly((Observable)new ObservableZipIterable(this, paramIterable, paramBiFunction));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\reactivex\rxjava3\core\Observable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */