.class public abstract Lio/reactivex/rxjava3/core/Single;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/core/SingleSource;
.source "Single.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/core/SingleSource<",
    "TT;>;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 116
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static amb(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 138
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 139
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleAmb;
    const/4 v1, 0
    invoke-direct { v0, v1, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleAmb;-><init>([Lio/reactivex/rxjava3/core/SingleSource;Ljava/lang/Iterable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static varargs ambArray([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 3
  .line 163
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 164
    array-length v0, p0
    if-nez v0, :L0
  .line 165
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->emptyThrower()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Single;->error(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
  :L0
  .line 167
    array-length v0, p0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 169
    aget-object p0, p0, v0
  .line 170
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Single;->wrap(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
  :L1
  .line 172
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleAmb;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleAmb;-><init>([Lio/reactivex/rxjava3/core/SingleSource;Ljava/lang/Iterable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "source1",
      "source2"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 306
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 307
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 308
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 341
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 342
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 343
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 344
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 379
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 380
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 381
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 382
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 383
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 197
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
    const/4 v0, 2
  .line 246
    invoke-static { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->concat(Lorg/reactivestreams/Publisher;I)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lorg/reactivestreams/Publisher;I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "prefetch"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 274
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 275
    const-string v0, "prefetch"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 276
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/FlowableConcatMapSinglePublisher;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    sget-object v2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, v1, v2, p1 }, Lio/reactivex/rxjava3/internal/operators/mixed/FlowableConcatMapSinglePublisher;-><init>(Lorg/reactivestreams/Publisher;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 219
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 220
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapSingle;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    sget-object v2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    const/4 v3, 2
    invoke-direct { v0, p0, v1, v2, v3 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArray([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 3
  .line 409
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayDelayError([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 3
  .line 435
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayEager([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 2
  .line 463
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEager(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayEagerDelayError([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 3
  .line 492
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatDelayError(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 519
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatDelayError(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 546
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatDelayError(Lorg/reactivestreams/Publisher;I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "prefetch"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 578
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 605
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Ljava/lang/Iterable;I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 637
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 1
    invoke-virtual { p0, v0, v1, p1, v2 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 666
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEager(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Lorg/reactivestreams/Publisher;I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 700
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, p1, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEager(Lio/reactivex/rxjava3/functions/Function;II)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 729
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Ljava/lang/Iterable;I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 761
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 792
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Lorg/reactivestreams/Publisher;I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 826
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/operators/single/SingleInternalHelper;->toFlowable()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1, v1 }, Lio/reactivex/rxjava3/core/Flowable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static create(Lio/reactivex/rxjava3/core/SingleOnSubscribe;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "source"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleOnSubscribe<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 876
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 877
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleCreate;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleCreate;-><init>(Lio/reactivex/rxjava3/core/SingleOnSubscribe;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static defer(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "supplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 899
    const-string v0, "supplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 900
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDefer;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDefer;-><init>(Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static error(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "supplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 921
    const-string v0, "supplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 922
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleError;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleError;-><init>(Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static error(Ljava/lang/Throwable;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "throwable"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Throwable;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 948
    const-string v0, "throwable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 949
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justSupplier(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Single;->error(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "callable"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/Callable<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 986
    const-string v0, "callable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 987
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFromCallable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFromCallable;-><init>(Ljava/util/concurrent/Callable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromCompletionStage(Ljava/util/concurrent/CompletionStage;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stage"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/CompletionStage<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5584
    const-string v0, "stage is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5585
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/SingleFromCompletionStage;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/jdk8/SingleFromCompletionStage;-><init>(Ljava/util/concurrent/CompletionStage;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromFuture(Ljava/util/concurrent/Future;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "future"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/Future<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 1
  .line 1023
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromFuture(Ljava/util/concurrent/Future;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromFuture(Ljava/util/concurrent/Future;JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "future",
      "timeout",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/Future<",
      "+TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1061
    invoke-static { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Flowable;->fromFuture(Ljava/util/concurrent/Future;JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromMaybe(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maybe"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/MaybeSource<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 1084
    const-string v0, "maybe is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1085
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeToSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeToSingle;-><init>(Lio/reactivex/rxjava3/core/MaybeSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromMaybe(Lio/reactivex/rxjava3/core/MaybeSource;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "maybe",
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/MaybeSource<",
      "TT;>;TT;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 1109
    const-string v0, "maybe is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1110
    const-string v0, "defaultItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1111
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeToSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeToSingle;-><init>(Lio/reactivex/rxjava3/core/MaybeSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromObservable(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "observable"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 1176
    const-string v0, "observable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1177
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "publisher"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->UNBOUNDED_IN:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 1150
    const-string v0, "publisher is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1151
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFromPublisher;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFromPublisher;-><init>(Lorg/reactivestreams/Publisher;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static fromSupplier(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "supplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 1215
    const-string v0, "supplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1216
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFromSupplier;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFromSupplier;-><init>(Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "item"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 1243
    const-string v0, "item is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1244
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleJust;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleJust;-><init>(Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "source1",
      "source2"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1401
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1402
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1403
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 v0, 0
    const v1, 2147483647
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1453
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1454
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1455
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1456
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 0
    const v0, 2147483647
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 1508
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1509
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1510
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1511
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1512
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 0
    const p3, 2147483647
    invoke-virtual { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 1283
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 1322
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1323
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableFlatMapSinglePublisher;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 0
    const v3, 2147483647
    invoke-direct { v0, p0, v1, v2, v3 }, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableFlatMapSinglePublisher;-><init>(Lorg/reactivestreams/Publisher;Lio/reactivex/rxjava3/functions/Function;ZI)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "source"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 1353
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1354
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMap;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static varargs mergeArray([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 4
  .line 1551
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 1
    array-length p0, p0
    invoke-static { v2, p0 }, Ljava/lang/Math;->max(II)I
    move-result p0
    const/4 v2, 0
    invoke-virtual { v0, v1, v2, p0 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs mergeArrayDelayError([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 4
  .line 1587
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    array-length p0, p0
    const/4 v2, 1
    invoke-static { v2, p0 }, Ljava/lang/Math;->max(II)I
    move-result p0
    invoke-virtual { v0, v1, v2, p0 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "source1",
      "source2"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1678
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1679
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1680
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 v0, 1
    const v1, 2147483647
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1719
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1720
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1721
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1722
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 1
    const v0, 2147483647
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 1763
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1764
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1765
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1766
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1767
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 1
    const p3, 2147483647
    invoke-virtual { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1614
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Flowable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    const v2, 2147483647
    invoke-virtual { p0, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Flowable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 1641
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1642
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableFlatMapSinglePublisher;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 1
    const v3, 2147483647
    invoke-direct { v0, p0, v1, v2, v3 }, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableFlatMapSinglePublisher;-><init>(Lorg/reactivestreams/Publisher;Lio/reactivex/rxjava3/functions/Function;ZI)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static never()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 1
  .line 1787
    sget-object v0, Lio/reactivex/rxjava3/internal/operators/single/SingleNever;->INSTANCE:Lio/reactivex/rxjava3/core/Single;
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public static sequenceEqual(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "source1",
      "source2"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 1857
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1858
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1859
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleEquals;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleEquals;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static switchOnNext(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1892
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1893
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/FlowableSwitchMapSinglePublisher;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 0
    invoke-direct { v0, p0, v1, v2 }, Lio/reactivex/rxjava3/internal/operators/mixed/FlowableSwitchMapSinglePublisher;-><init>(Lorg/reactivestreams/Publisher;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method public static switchOnNextDelayError(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1927
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1928
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/FlowableSwitchMapSinglePublisher;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 1
    invoke-direct { v0, p0, v1, v2 }, Lio/reactivex/rxjava3/internal/operators/mixed/FlowableSwitchMapSinglePublisher;-><init>(Lorg/reactivestreams/Publisher;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p0
    return-object p0
.end method

.method private timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16,
      16
    }
    names = {
      "timeout",
      "unit",
      "scheduler",
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .registers 14
  .line 5303
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5304
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5305
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleTimeout;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move-object v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/single/SingleTimeout;-><init>(Lio/reactivex/rxjava3/core/SingleSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public static timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "delay",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 4
  .line 1808
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-static { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Single;->timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "delay",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 1833
    const-string v0, "unit is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1834
    const-string v0, "scheduler is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1835
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleTimer;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/single/SingleTimer;-><init>(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method private static toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "source"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 5546
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableSingleSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableSingleSingle;-><init>(Lio/reactivex/rxjava3/core/Flowable;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static unsafeCreate(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onSubscribe"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 1953
    const-string v0, "onSubscribe is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1954
    instance-of v0, p0, Lio/reactivex/rxjava3/core/Single;
    if-nez v0, :L0
  .line 1957
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFromUnsafeSource;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFromUnsafeSource;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
  :L0
  .line 1955
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "unsafeCreate(Single) should be upgraded"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static using(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "resourceSupplier",
      "sourceSupplier",
      "resourceCleanup"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TU;+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TU;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 1988
    invoke-static { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Single;->using(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;Z)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static using(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;Z)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "resourceSupplier",
      "sourceSupplier",
      "resourceCleanup",
      "eager"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TU;+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TU;>;Z)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 2026
    const-string v0, "resourceSupplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2027
    const-string v0, "sourceSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2028
    const-string v0, "resourceCleanup is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2030
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleUsing;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/single/SingleUsing;-><init>(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static wrap(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "source"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 2051
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2052
    instance-of v0, p0, Lio/reactivex/rxjava3/core/Single;
    if-eqz v0, :L0
  .line 2053
    check-cast p0, Lio/reactivex/rxjava3/core/Single;
    invoke-static { p0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
  :L0
  .line 2055
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFromUnsafeSource;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFromUnsafeSource;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function9;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4",
      "source5",
      "source6",
      "source7",
      "source8",
      "source9",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "T4:",
      "Ljava/lang/Object;",
      "T5:",
      "Ljava/lang/Object;",
      "T6:",
      "Ljava/lang/Object;",
      "T7:",
      "Ljava/lang/Object;",
      "T8:",
      "Ljava/lang/Object;",
      "T9:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT8;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT9;>;",
      "Lio/reactivex/rxjava3/functions/Function9<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;-TT8;-TT9;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 2515
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2516
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2517
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2518
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2519
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2520
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2521
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2522
    const-string v0, "source8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2523
    const-string v0, "source9 is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2524
    const-string/jumbo v0, "zipper is null"
    invoke-static { p9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2525
    invoke-static { p9 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function9;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p9
    filled-new-array/range { p0 .. p8 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p9, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function8;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4",
      "source5",
      "source6",
      "source7",
      "source8",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "T4:",
      "Ljava/lang/Object;",
      "T5:",
      "Ljava/lang/Object;",
      "T6:",
      "Ljava/lang/Object;",
      "T7:",
      "Ljava/lang/Object;",
      "T8:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT8;>;",
      "Lio/reactivex/rxjava3/functions/Function8<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;-TT8;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 2445
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2446
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2447
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2448
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2449
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2450
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2451
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2452
    const-string v0, "source8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2453
    const-string/jumbo v0, "zipper is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2454
    invoke-static { p8 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function8;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p8
    filled-new-array/range { p0 .. p7 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p8, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function7;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4",
      "source5",
      "source6",
      "source7",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "T4:",
      "Ljava/lang/Object;",
      "T5:",
      "Ljava/lang/Object;",
      "T6:",
      "Ljava/lang/Object;",
      "T7:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/functions/Function7<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 2381
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2382
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2383
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2384
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2385
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2386
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2387
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2388
    const-string/jumbo v0, "zipper is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2389
    invoke-static { p7 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function7;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p7
    filled-new-array/range { p0 .. p6 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p7, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function6;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4",
      "source5",
      "source6",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "T4:",
      "Ljava/lang/Object;",
      "T5:",
      "Ljava/lang/Object;",
      "T6:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/functions/Function6<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 8
  .line 2321
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2322
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2323
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2324
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2325
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2326
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2327
    const-string/jumbo v0, "zipper is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2328
    invoke-static { p6 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function6;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p6
    filled-new-array/range { p0 .. p5 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p6, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4",
      "source5",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "T4:",
      "Ljava/lang/Object;",
      "T5:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/functions/Function5<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 7
  .line 2266
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2267
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2268
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2269
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2270
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2271
    const-string/jumbo v0, "zipper is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2272
    invoke-static { p5 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p5
    filled-new-array { p0, p1, p2, p3, p4 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p5, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "source4",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "T4:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/functions/Function4<",
      "-TT1;-TT2;-TT3;-TT4;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 2215
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2216
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2217
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2218
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2219
    const-string/jumbo v0, "zipper is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2220
    invoke-static { p4 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p4
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p4, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "source3",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "T3:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/functions/Function3<",
      "-TT1;-TT2;-TT3;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 2170
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2171
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2172
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2173
    const-string/jumbo v0, "zipper is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2174
    invoke-static { p3 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p3
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p3, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T1:",
      "Ljava/lang/Object;",
      "T2:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT1;-TT2;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 2129
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2130
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2131
    const-string/jumbo v0, "zipper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2132
    invoke-static { p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p2
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p0
    invoke-static { p2, p0 }, Lio/reactivex/rxjava3/core/Single;->zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2093
    const-string/jumbo v0, "zipper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2094
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2095
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleZipIterable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleZipIterable;-><init>(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static varargs zipArray(Lio/reactivex/rxjava3/functions/Function;[Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "zipper",
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;[",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 3
  .line 2562
    const-string/jumbo v0, "zipper is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2563
    const-string v0, "sources is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2564
    array-length v0, p1
    if-nez v0, :L0
  .line 2565
    new-instance p0, Ljava/util/NoSuchElementException;
    invoke-direct { p0 }, Ljava/util/NoSuchElementException;-><init>()V
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Single;->error(Ljava/lang/Throwable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
  :L0
  .line 2567
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleZipArray;
    invoke-direct { v0, p1, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleZipArray;-><init>([Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public final ambWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 2588
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v0, 2
  .line 2589
    new-array v0, v0, [Lio/reactivex/rxjava3/core/SingleSource;
    const/4 v1, 0
    aput-object p0, v0, v1
    const/4 v1, 1
    aput-object p1, v0, v1
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Single;->ambArray([Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final blockingGet()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 3643
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingMultiObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingMultiObserver;-><init>()V
  .line 3644
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .line 3645
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingMultiObserver;->blockingGet()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public final blockingSubscribe()V
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3667
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->ERROR_CONSUMER:Lio/reactivex/rxjava3/functions/Consumer;
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Single;->blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "observer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleObserver<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3741
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3742
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingDisposableMultiObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingDisposableMultiObserver;-><init>()V
  .line 3743
    invoke-interface { p1, v0 }, Lio/reactivex/rxjava3/core/SingleObserver;->onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .line 3744
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .line 3745
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/internal/observers/BlockingDisposableMultiObserver;->blockingConsume(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onSuccess"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3691
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->ERROR_CONSUMER:Lio/reactivex/rxjava3/functions/Consumer;
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Single;->blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onSuccess",
      "onError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Ljava/lang/Throwable;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 3715
    const-string v0, "onSuccess is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3716
    const-string v0, "onError is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3717
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingMultiObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingMultiObserver;-><init>()V
  .line 3718
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .line 3719
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { v0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/observers/BlockingMultiObserver;->blockingConsume(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    return-void
.end method

.method public final cache()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 2658
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleCache;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleCache;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final cast(Ljava/lang/Class;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "clazz"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "+TU;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2680
    const-string v0, "clazz is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2681
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->castFunction(Ljava/lang/Class;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final compose(Lio/reactivex/rxjava3/core/SingleTransformer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "transformer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleTransformer<",
      "-TT;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2637
    const-string v0, "transformer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lio/reactivex/rxjava3/core/SingleTransformer;
    invoke-interface { p1, p0 }, Lio/reactivex/rxjava3/core/SingleTransformer;->apply(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/SingleSource;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->wrap(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2708
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2709
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMap;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMap;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Completable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 2736
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->flatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapMaybe(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/MaybeSource<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 2763
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->flatMapMaybe(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final concatWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 2790
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->concat(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final contains(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "item"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3966
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->equalsPredicate()Lio/reactivex/rxjava3/functions/BiPredicate;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Single;->contains(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final contains(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "item",
      "comparer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      "Lio/reactivex/rxjava3/functions/BiPredicate<",
      "Ljava/lang/Object;",
      "Ljava/lang/Object;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3989
    const-string v0, "item is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3990
    const-string v0, "comparer is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3991
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleContains;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/single/SingleContains;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiPredicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "time",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 10
  .line 2814
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Single;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "time",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
  .line 2864
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Single;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "time",
      "unit",
      "scheduler",
      "delayError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 2890
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2891
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2892
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDelay;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDelay;-><init>(Lio/reactivex/rxjava3/core/SingleSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;Z)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "time",
      "unit",
      "delayError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 2837
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Single;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "time",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 5
  .line 3022
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Single;->delaySubscription(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "time",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 3045
    invoke-static { p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->delaySubscription(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "subscriptionIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2916
    const-string v0, "subscriptionIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2917
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithCompletable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithCompletable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/CompletableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "subscriptionIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2968
    const-string v0, "subscriptionIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2969
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithObservable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithObservable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "subscriptionIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2942
    const-string v0, "subscriptionIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2943
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithSingle;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "subscriptionIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 2999
    const-string v0, "subscriptionIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3000
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithPublisher;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDelayWithPublisher;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lorg/reactivestreams/Publisher;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final dematerialize(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;",
      "Lio/reactivex/rxjava3/core/Notification<",
      "TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3085
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3086
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDematerialize;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDematerialize;-><init>(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final doAfterSuccess(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onAfterSuccess"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3110
    const-string v0, "onAfterSuccess is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3111
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoAfterSuccess;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoAfterSuccess;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Consumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doAfterTerminate(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onAfterTerminate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3140
    const-string v0, "onAfterTerminate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3141
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoAfterTerminate;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoAfterTerminate;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doFinally(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onFinally"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3168
    const-string v0, "onFinally is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3169
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoFinally;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoFinally;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnDispose(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onDispose"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3338
    const-string v0, "onDispose is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3339
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnDispose;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnDispose;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3315
    const-string v0, "onError is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3316
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnError;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnError;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Consumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnEvent(Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onEvent"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BiConsumer<",
      "-TT;-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3292
    const-string v0, "onEvent is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3293
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnEvent;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnEvent;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/BiConsumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnLifecycle(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onSubscribe",
      "onDispose"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Lio/reactivex/rxjava3/disposables/Disposable;",
      ">;",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3195
    const-string v0, "onSubscribe is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3196
    const-string v0, "onDispose is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3197
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnLifecycle;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnLifecycle;-><init>(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnSubscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onSubscribe"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Lio/reactivex/rxjava3/disposables/Disposable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3219
    const-string v0, "onSubscribe is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3220
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnSubscribe;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnSubscribe;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Consumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnSuccess(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onSuccess"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3270
    const-string v0, "onSuccess is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3271
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnSuccess;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnSuccess;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Consumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final doOnTerminate(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onTerminate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3247
    const-string v0, "onTerminate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3248
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnTerminate;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDoOnTerminate;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "predicate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-TT;>;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3364
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3365
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeFilterSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeFilterSingle;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3389
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3390
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMap;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMap;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "combiner"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3422
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3423
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3424
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapBiSelector;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapBiSelector;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onSuccessMapper",
      "onErrorMapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TR;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Ljava/lang/Throwable;",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3454
    const-string v0, "onSuccessMapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3455
    const-string v0, "onErrorMapper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3456
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapNotification;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapNotification;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Completable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3620
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3621
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapCompletable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapCompletable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapMaybe(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/MaybeSource<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3480
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3481
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapMaybe;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapMaybe;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapObservable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3594
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3595
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/SingleFlatMapObservable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/mixed/SingleFlatMapObservable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapPublisher(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lorg/reactivestreams/Publisher<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3510
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3511
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapPublisher;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapPublisher;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final flattenAsFlowable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Ljava/lang/Iterable<",
      "+TU;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3541
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3542
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapIterableFlowable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapIterableFlowable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final flattenAsObservable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Ljava/lang/Iterable<",
      "+TU;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3569
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3570
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapIterableObservable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleFlatMapIterableObservable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flattenStreamAsFlowable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Ljava/util/stream/Stream<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5678
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5679
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/SingleFlattenStreamAsFlowable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/jdk8/SingleFlattenStreamAsFlowable;-><init>(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final flattenStreamAsObservable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Ljava/util/stream/Stream<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5719
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5720
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/SingleFlattenStreamAsObservable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/jdk8/SingleFlattenStreamAsObservable;-><init>(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final hide()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 2608
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleHide;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleHide;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final ignoreElement()Lio/reactivex/rxjava3/core/Completable;
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5348
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/completable/CompletableFromSingle;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/completable/CompletableFromSingle;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object v0
    return-object v0
.end method

.method public final lift(Lio/reactivex/rxjava3/core/SingleOperator;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "lift"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleOperator<",
      "+TR;-TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3896
    const-string v0, "lift is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3897
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleLift;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleLift;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleOperator;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 3921
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3922
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleMap;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleMap;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final mapOptional(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mapper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;",
      "Ljava/util/Optional<",
      "+TR;>;>;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5610
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5611
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/SingleMapOptional;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/jdk8/SingleMapOptional;-><init>(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final materialize()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/core/Notification<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 3943
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleMaterialize;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleMaterialize;-><init>(Lio/reactivex/rxjava3/core/Single;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final mergeWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 4019
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->merge(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 4069
    const-string v0, "scheduler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4070
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleObserveOn;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleObserveOn;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final ofType(Ljava/lang/Class;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "clazz"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4043
    const-string v0, "clazz is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4044
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->isInstanceOf(Ljava/lang/Class;)Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Maybe;->cast(Ljava/lang/Class;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorComplete()Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 4181
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->alwaysTrue()Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->onErrorComplete(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    return-object v0
.end method

.method public final onErrorComplete(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "predicate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4203
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4205
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleOnErrorComplete;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleOnErrorComplete;-><init>(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorResumeNext(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fallbackSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Ljava/lang/Throwable;",
      "+",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4242
    const-string v0, "fallbackSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4243
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleResumeNext;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleResumeNext;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorResumeWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4161
    const-string v0, "fallback is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4162
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justFunction(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->onErrorResumeNext(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorReturn(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "itemSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Ljava/lang/Throwable;",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4104
    const-string v0, "itemSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4105
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleOnErrorReturn;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleOnErrorReturn;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorReturnItem(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "item"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4125
    const-string v0, "item is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4126
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleOnErrorReturn;
    const/4 v1, 0
    invoke-direct { v0, p0, v1, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleOnErrorReturn;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/Function;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final onTerminateDetach()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 4264
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleDetach;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleDetach;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final repeat()Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 4285
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Flowable;->repeat()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    return-object v0
.end method

.method public final repeat(J)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "times"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4308
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lio/reactivex/rxjava3/core/Flowable;->repeat(J)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final repeatUntil(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stop"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BooleanSupplier;",
      ")",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4362
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Flowable;->repeatUntil(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final repeatWhen(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "handler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "Ljava/lang/Object;",
      ">;+",
      "Lorg/reactivestreams/Publisher<",
      "*>;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4337
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Flowable;->repeatWhen(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final retry()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 4380
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Flowable;->retry()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final retry(J)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "times"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4401
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lio/reactivex/rxjava3/core/Flowable;->retry(J)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "times",
      "predicate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 4448
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Flowable;->retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final retry(Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "predicate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BiPredicate<",
      "-",
      "Ljava/lang/Integer;",
      "-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4423
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Flowable;->retry(Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final retry(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "predicate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4470
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Flowable;->retry(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final retryUntil(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stop"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BooleanSupplier;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4490
    const-string v0, "stop is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const-wide v0, 9223372036854775807L
  .line 4491
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->predicateReverseFor(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object p1
    invoke-virtual { p0, v0, v1, p1 }, Lio/reactivex/rxjava3/core/Single;->retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final retryWhen(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "handler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "Ljava/lang/Throwable;",
      ">;+",
      "Lorg/reactivestreams/Publisher<",
      "*>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4542
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Flowable;->retryWhen(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->toSingle(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final safeSubscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "observer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleObserver<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4566
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4567
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/SafeSingleObserver;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/internal/observers/SafeSingleObserver;-><init>(Lio/reactivex/rxjava3/core/SingleObserver;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-void
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ")",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4591
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4592
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Completable;->wrap(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Completable;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concat(Lorg/reactivestreams/Publisher;Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/MaybeSource<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4641
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4642
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Maybe;->wrap(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Maybe;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concat(Lorg/reactivestreams/Publisher;Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4616
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4617
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->wrap(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/core/Flowable;->concat(Lorg/reactivestreams/Publisher;Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lorg/reactivestreams/Publisher<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4689
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4690
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Flowable;->startWith(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4663
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4664
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Single;->toObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final subscribe()Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4712
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object v0
    return-object v0
.end method

.method public final subscribe(Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onCallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BiConsumer<",
      "-TT;-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4737
    const-string v0, "onCallback is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4739
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BiConsumerSingleObserver;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/internal/observers/BiConsumerSingleObserver;-><init>(Lio/reactivex/rxjava3/functions/BiConsumer;)V
  .line 4740
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-object v0
.end method

.method public final subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onSuccess"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;)",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 4768
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object p1
    return-object p1
.end method

.method public final subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onSuccess",
      "onError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Ljava/lang/Throwable;",
      ">;)",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4795
    const-string v0, "onSuccess is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4796
    const-string v0, "onError is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4798
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/ConsumerSingleObserver;
    invoke-direct { v0, p1, p2 }, Lio/reactivex/rxjava3/internal/observers/ConsumerSingleObserver;-><init>(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)V
  .line 4799
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-object v0
.end method

.method public final subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "observer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleObserver<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .catch Ljava/lang/NullPointerException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 4806
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4808
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onSubscribe(Lio/reactivex/rxjava3/core/Single;Lio/reactivex/rxjava3/core/SingleObserver;)Lio/reactivex/rxjava3/core/SingleObserver;
    move-result-object p1
  .line 4810
    const-string v0, "The RxJavaPlugins.onSubscribe hook returned a null SingleObserver. Please check the handler provided to RxJavaPlugins.setOnSingleSubscribe for invalid null returns. Further reading: https://github.com/ReactiveX/RxJava/wiki/Plugins"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  :L0
  .line 4813
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->subscribeActual(Lio/reactivex/rxjava3/core/SingleObserver;)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 4817
    invoke-static { p1 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->throwIfFatal(Ljava/lang/Throwable;)V
  .line 4818
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "subscribeActual failed"
    invoke-direct { v0, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
  .line 4819
    invoke-virtual { v0, p1 }, Ljava/lang/NullPointerException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 4820
    throw v0
  :L3
    move-exception p1
  .line 4815
    throw p1
.end method

.method protected abstract subscribeActual(Lio/reactivex/rxjava3/core/SingleObserver;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "observer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/SingleObserver<",
      "-TT;>;)V"
    }
  .end annotation
.end method

.method public final subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 4888
    const-string v0, "scheduler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4889
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleSubscribeOn;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleSubscribeOn;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final subscribeWith(Lio/reactivex/rxjava3/core/SingleObserver;)Lio/reactivex/rxjava3/core/SingleObserver;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "observer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<E::",
      "Lio/reactivex/rxjava3/core/SingleObserver<",
      "-TT;>;>(TE;)TE;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 4863
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-object p1
.end method

.method public final takeUntil(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5140
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5141
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/completable/CompletableToFlowable;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/internal/operators/completable/CompletableToFlowable;-><init>(Lio/reactivex/rxjava3/core/CompletableSource;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->takeUntil(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final takeUntil(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<E:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TE;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5201
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5202
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleToFlowable;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleToFlowable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->takeUntil(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final takeUntil(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "other"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<E:",
      "Ljava/lang/Object;",
      ">(",
      "Lorg/reactivestreams/Publisher<",
      "TE;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5173
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5174
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleTakeUntil;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleTakeUntil;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lorg/reactivestreams/Publisher;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final test()Lio/reactivex/rxjava3/observers/TestObserver;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/observers/TestObserver<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5512
    new-instance v0, Lio/reactivex/rxjava3/observers/TestObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/observers/TestObserver;-><init>()V
  .line 5513
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-object v0
.end method

.method public final test(Z)Lio/reactivex/rxjava3/observers/TestObserver;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dispose"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)",
      "Lio/reactivex/rxjava3/observers/TestObserver<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5534
    new-instance v0, Lio/reactivex/rxjava3/observers/TestObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/observers/TestObserver;-><init>()V
    if-eqz p1, :L0
  .line 5537
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/observers/TestObserver;->dispose()V
  :L0
  .line 5540
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribe(Lio/reactivex/rxjava3/core/SingleObserver;)V
    return-object v0
.end method

.method public final timeInterval()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 3
  .line 4915
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Single;->timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final timeInterval(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 4943
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Single;->timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timeInterval(Ljava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 3
  .line 4971
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Single;->timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 5000
    const-string v0, "unit is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5001
    const-string v0, "scheduler is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5002
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleTimeInterval;
    const/4 v1, 1
    invoke-direct { v0, p0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleTimeInterval;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "timeout",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 10
  .line 5224
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Single;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timeout",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
  .line 5248
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Single;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "timeout",
      "unit",
      "scheduler",
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 7
  .line 5272
    const-string v0, "fallback is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5273
    invoke-direct/range { p0 .. p5 }, Lio/reactivex/rxjava3/core/Single;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timeout",
      "unit",
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 12
  .line 5298
    const-string v0, "fallback is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5299
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v5
    move-object v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/core/Single;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timestamp()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 3
  .line 5028
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Single;->timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final timestamp(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 5056
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Single;->timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timestamp(Ljava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 3
  .line 5084
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Single;->timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 5113
    const-string v0, "unit is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5114
    const-string v0, "scheduler is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5115
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleTimeInterval;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleTimeInterval;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final to(Lio/reactivex/rxjava3/core/SingleConverter;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "converter"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleConverter<",
      "TT;+TR;>;)TR;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5328
    const-string v0, "converter is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lio/reactivex/rxjava3/core/SingleConverter;
    invoke-interface { p1, p0 }, Lio/reactivex/rxjava3/core/SingleConverter;->apply(Lio/reactivex/rxjava3/core/Single;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final toCompletionStage()Ljava/util/concurrent/CompletionStage;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/concurrent/CompletionStage<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 5635
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/CompletionStageConsumer;
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/internal/jdk8/CompletionStageConsumer;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribeWith(Lio/reactivex/rxjava3/core/SingleObserver;)Lio/reactivex/rxjava3/core/SingleObserver;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/CompletionStage;
    return-object v0
.end method

.method public final toFlowable()Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5370
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/FuseToFlowable;
    if-eqz v0, :L0
  .line 5371
    move-object v0, p0
    check-cast v0, Lio/reactivex/rxjava3/internal/fuseable/FuseToFlowable;
    invoke-interface { v0 }, Lio/reactivex/rxjava3/internal/fuseable/FuseToFlowable;->fuseToFlowable()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    return-object v0
  :L0
  .line 5373
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleToFlowable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleToFlowable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    return-object v0
.end method

.method public final toFuture()Ljava/util/concurrent/Future;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/concurrent/Future<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5394
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/FutureMultiObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/FutureMultiObserver;-><init>()V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Single;->subscribeWith(Lio/reactivex/rxjava3/core/SingleObserver;)Lio/reactivex/rxjava3/core/SingleObserver;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/Future;
    return-object v0
.end method

.method public final toMaybe()Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5413
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/FuseToMaybe;
    if-eqz v0, :L0
  .line 5414
    move-object v0, p0
    check-cast v0, Lio/reactivex/rxjava3/internal/fuseable/FuseToMaybe;
    invoke-interface { v0 }, Lio/reactivex/rxjava3/internal/fuseable/FuseToMaybe;->fuseToMaybe()Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    return-object v0
  :L0
  .line 5416
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeFromSingle;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeFromSingle;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    return-object v0
.end method

.method public final toObservable()Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5434
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/FuseToObservable;
    if-eqz v0, :L0
  .line 5435
    move-object v0, p0
    check-cast v0, Lio/reactivex/rxjava3/internal/fuseable/FuseToObservable;
    invoke-interface { v0 }, Lio/reactivex/rxjava3/internal/fuseable/FuseToObservable;->fuseToObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
  :L0
  .line 5437
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleToObservable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleToObservable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final unsubscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 5459
    const-string v0, "scheduler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5460
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleUnsubscribeOn;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/single/SingleUnsubscribeOn;-><init>(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final zipWith(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "other",
      "zipper"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/SingleSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5491
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Single;->zip(Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/core/SingleSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method
