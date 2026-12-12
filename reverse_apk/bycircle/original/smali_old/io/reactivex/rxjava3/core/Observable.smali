.class public abstract Lio/reactivex/rxjava3/core/Observable;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/core/ObservableSource;
.source "Observable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/core/ObservableSource<",
    "TT;>;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 102
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static amb(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 126
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 127
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAmb;
    const/4 v1, 0
    invoke-direct { v0, v1, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAmb;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs ambArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 154
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 155
    array-length v0, p0
    if-nez v0, :L0
  .line 157
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 160
    aget-object p0, p0, v0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L1
  .line 162
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAmb;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAmb;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static bufferSize()I
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .registers 1
  .line 174
    invoke-static { }, Lio/reactivex/rxjava3/core/Flowable;->bufferSize()I
    move-result v0
    return v0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function9;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT8;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT9;>;",
      "Lio/reactivex/rxjava3/functions/Function9<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;-TT8;-TT9;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 826
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 827
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 828
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 829
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 830
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 831
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 832
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 833
    const-string v0, "source8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 834
    const-string v0, "source9 is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 835
    const-string v0, "combiner is null"
    invoke-static { p9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 836
    filled-new-array/range { p0 .. p8 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p9 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function9;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function8;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT8;>;",
      "Lio/reactivex/rxjava3/functions/Function8<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;-TT8;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 752
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 753
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 754
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 755
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 756
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 757
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 758
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 759
    const-string v0, "source8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 760
    const-string v0, "combiner is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 761
    filled-new-array/range { p0 .. p7 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p8 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function8;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function7;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/functions/Function7<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 683
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 684
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 685
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 686
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 687
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 688
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 689
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 690
    const-string v0, "combiner is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 691
    filled-new-array/range { p0 .. p6 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p7 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function7;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function6;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/functions/Function6<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 8
  .line 618
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 619
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 620
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 621
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 622
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 623
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 624
    const-string v0, "combiner is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 625
    filled-new-array/range { p0 .. p5 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p6 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function6;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/functions/Function5<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 7
  .line 559
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 560
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 561
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 562
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 563
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 564
    const-string v0, "combiner is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 565
    filled-new-array { p0, p1, p2, p3, p4 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p5 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/functions/Function4<",
      "-TT1;-TT2;-TT3;-TT4;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 504
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 505
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 506
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 507
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 508
    const-string v0, "combiner is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 509
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p4 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/functions/Function3<",
      "-TT1;-TT2;-TT3;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 454
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 455
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 456
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 457
    const-string v0, "combiner is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 458
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p3 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT1;-TT2;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 409
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 410
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 411
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 412
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result p2
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;)",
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
  .line 218
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->combineLatest(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatest(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "combiner",
      "bufferSize"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 265
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 266
    const-string v0, "combiner is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 267
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    shl-int/lit8 v5, p2, 1
  .line 271
    new-instance p2, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;
    const/4 v2, 0
    const/4 v6, 0
    move-object v1, p2
    move-object v3, p0
    move-object v4, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { p2 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "combiner"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;)",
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
  .line 315
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatestArray([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "combiner",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 362
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 363
    array-length v0, p0
    if-nez v0, :L0
  .line 364
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 366
    const-string v0, "combiner is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 367
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    shl-int/lit8 v5, p2, 1
  .line 371
    new-instance p2, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;
    const/4 v3, 0
    const/4 v6, 0
    move-object v1, p2
    move-object v2, p0
    move-object v4, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { p2 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatestArrayDelayError([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "combiner"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;)",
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
  .line 880
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestArrayDelayError([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatestArrayDelayError([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "combiner",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 927
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 928
    const-string v0, "combiner is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 929
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 930
    array-length v0, p0
    if-nez v0, :L0
  .line 931
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
    shl-int/lit8 v4, p2, 1
  .line 935
    new-instance p2, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;
    const/4 v2, 0
    const/4 v5, 1
    move-object v0, p2
    move-object v1, p0
    move-object v3, p1
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { p2 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatestDelayError(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;)",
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
  .line 979
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->combineLatestDelayError(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static combineLatestDelayError(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "combiner",
      "bufferSize"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 1026
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1027
    const-string v0, "combiner is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1028
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    shl-int/lit8 v5, p2, 1
  .line 1032
    new-instance p2, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;
    const/4 v2, 0
    const/4 v6, 1
    move-object v1, p2
    move-object v3, p0
    move-object v4, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCombineLatest;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { p2 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 2
  .line 1079
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->concat(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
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
  .line 1107
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1108
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 1109
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    sget-object v2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, v1, p1, v2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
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
  .line 1135
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1136
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1137
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1167
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1168
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1169
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1170
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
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
  .line 1202
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1203
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1204
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1205
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1206
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concat(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 4
  .line 1054
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1055
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v2
    invoke-virtual { p0, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->concatMapDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 5
  .line 1230
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1231
    array-length v0, p0
    if-nez v0, :L0
  .line 1232
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 1234
    array-length v0, p0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 1235
    aget-object p0, p0, v0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L1
  .line 1237
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v2
    sget-object v3, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, v1, v2, v3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayDelayError([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 1259
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1260
    array-length v0, p0
    if-nez v0, :L0
  .line 1261
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 1263
    array-length v0, p0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 1265
    aget-object p0, p0, v0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L1
  .line 1268
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->concatDelayError(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayEager(II[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "maxConcurrency",
      "bufferSize",
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(II[",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 5
  .line 1325
    invoke-static { p2 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p2, v0, v1, p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayEager([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 1294
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { v0, v1, p0 }, Lio/reactivex/rxjava3/core/Observable;->concatArrayEager(II[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayEagerDelayError(II[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "maxConcurrency",
      "bufferSize",
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(II[",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 5
  .line 1384
    invoke-static { p2 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p2, v0, v1, p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs concatArrayEagerDelayError([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 1352
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { v0, v1, p0 }, Lio/reactivex/rxjava3/core/Observable;->concatArrayEagerDelayError(II[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatDelayError(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 1431
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    const/4 v1, 1
    invoke-static { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatDelayError(Lio/reactivex/rxjava3/core/ObservableSource;IZ)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatDelayError(Lio/reactivex/rxjava3/core/ObservableSource;IZ)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "bufferSize",
      "tillTheEnd"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;IZ)",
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
  .line 1458
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1459
    const-string v0, "bufferSize is null"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 1460
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    if-eqz p2, :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L1
  :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L1
    invoke-direct { v0, p0, v1, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatDelayError(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 2
  .line 1407
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1408
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->concatDelayError(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 1541
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatEager(Lio/reactivex/rxjava3/core/ObservableSource;II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Lio/reactivex/rxjava3/core/ObservableSource;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;II)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 1573
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEager(Lio/reactivex/rxjava3/functions/Function;II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 1485
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatEager(Ljava/lang/Iterable;II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEager(Ljava/lang/Iterable;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;II)",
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
  .line 1516
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 1657
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatEagerDelayError(Lio/reactivex/rxjava3/core/ObservableSource;II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Lio/reactivex/rxjava3/core/ObservableSource;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;II)",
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
  .line 1688
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 1599
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatEagerDelayError(Ljava/lang/Iterable;II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static concatEagerDelayError(Ljava/lang/Iterable;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;II)",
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
  .line 1631
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static create(Lio/reactivex/rxjava3/core/ObservableOnSubscribe;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableOnSubscribe<",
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
  .registers 2
  .line 1746
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1747
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCreate;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCreate;-><init>(Lio/reactivex/rxjava3/core/ObservableOnSubscribe;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static defer(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 2
  .line 1778
    const-string v0, "supplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1779
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDefer;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDefer;-><init>(Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method private doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "onNext",
      "onError",
      "onComplete",
      "onAfterTerminate"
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
      ">;",
      "Lio/reactivex/rxjava3/functions/Action;",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 12
  .line 8584
    const-string v0, "onNext is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8585
    const-string v0, "onError is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8586
    const-string v0, "onComplete is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8587
    const-string v0, "onAfterTerminate is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8588
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoOnEach;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoOnEach;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public static empty()Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 1
  .line 1802
    sget-object v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableEmpty;->INSTANCE:Lio/reactivex/rxjava3/core/Observable;
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public static error(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 1827
    const-string v0, "supplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1828
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableError;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableError;-><init>(Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static error(Ljava/lang/Throwable;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 1853
    const-string v0, "throwable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1854
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justSupplier(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->error(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromAction(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "action"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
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
  .line 1883
    const-string v0, "action is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1884
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromAction;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromAction;-><init>(Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "items"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 1909
    const-string v0, "items is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1910
    array-length v0, p0
    if-nez v0, :L0
  .line 1911
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 1913
    array-length v0, p0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 1914
    aget-object p0, p0, v0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L1
  .line 1916
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromArray;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromArray;-><init>([Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 1953
    const-string v0, "callable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1954
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromCallable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromCallable;-><init>(Ljava/util/concurrent/Callable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromCompletable(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "completableSource"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ")",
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
  .line 1974
    const-string v0, "completableSource is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 1975
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromCompletable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromCompletable;-><init>(Lio/reactivex/rxjava3/core/CompletableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromCompletionStage(Ljava/util/concurrent/CompletionStage;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 16545
    const-string v0, "stage is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16546
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableFromCompletionStage;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableFromCompletionStage;-><init>(Ljava/util/concurrent/CompletionStage;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromFuture(Ljava/util/concurrent/Future;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 2012
    const-string v0, "future is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2013
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromFuture;
    const-wide/16 v1, 0
    const/4 v3, 0
    invoke-direct { v0, p0, v1, v2, v3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromFuture;-><init>(Ljava/util/concurrent/Future;JLjava/util/concurrent/TimeUnit;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromFuture(Ljava/util/concurrent/Future;JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 2054
    const-string v0, "future is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2055
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2056
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromFuture;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromFuture;-><init>(Ljava/util/concurrent/Future;JLjava/util/concurrent/TimeUnit;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Ljava/lang/Iterable<",
      "+TT;>;)",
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
  .line 2082
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2083
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromIterable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromIterable;-><init>(Ljava/lang/Iterable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromMaybe(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 2106
    const-string v0, "maybe is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2107
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeToObservable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/maybe/MaybeToObservable;-><init>(Lio/reactivex/rxjava3/core/MaybeSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromOptional(Ljava/util/Optional;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "optional"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Optional<",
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
  .registers 2
  .line 16511
    const-string v0, "optional is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16512
    new-instance v0, Lio/reactivex/rxjava3/core/Observable$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/core/Observable$$ExternalSyntheticLambda0;-><init>()V
    invoke-virtual { p0, v0 }, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;
    move-result-object p0
    new-instance v0, Lio/reactivex/rxjava3/core/Observable$$ExternalSyntheticLambda1;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/core/Observable$$ExternalSyntheticLambda1;-><init>()V
    invoke-virtual { p0, v0 }, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/core/Observable;
    return-object p0
.end method

.method public static fromPublisher(Lorg/reactivestreams/Publisher;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 2143
    const-string v0, "publisher is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2144
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromPublisher;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromPublisher;-><init>(Lorg/reactivestreams/Publisher;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromRunnable(Ljava/lang/Runnable;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "run"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Runnable;",
      ")",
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
  .line 2173
    const-string v0, "run is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2174
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromRunnable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromRunnable;-><init>(Ljava/lang/Runnable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromSingle(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 2196
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2197
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/single/SingleToObservable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/single/SingleToObservable;-><init>(Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromStream(Ljava/util/stream/Stream;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stream"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/stream/Stream<",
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
  .registers 2
  .line 16588
    const-string v0, "stream is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16589
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableFromStream;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableFromStream;-><init>(Ljava/util/stream/Stream;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static fromSupplier(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 2234
    const-string v0, "supplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2235
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromSupplier;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromSupplier;-><init>(Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static generate(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "generator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "Lio/reactivex/rxjava3/core/Emitter<",
      "TT;>;>;)",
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
  .line 2264
    const-string v0, "generator is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2265
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->nullSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
  .line 2266
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->simpleGenerator(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/functions/BiFunction;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
  .line 2265
    invoke-static { v0, p0, v1 }, Lio/reactivex/rxjava3/core/Observable;->generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "initialState",
      "generator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "S:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TS;>;",
      "Lio/reactivex/rxjava3/functions/BiConsumer<",
      "TS;",
      "Lio/reactivex/rxjava3/core/Emitter<",
      "TT;>;>;)",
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
  .line 2297
    const-string v0, "generator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2298
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->simpleBiGenerator(Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/functions/BiFunction;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "initialState",
      "generator",
      "disposeState"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "S:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TS;>;",
      "Lio/reactivex/rxjava3/functions/BiConsumer<",
      "TS;",
      "Lio/reactivex/rxjava3/core/Emitter<",
      "TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TS;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 2334
    const-string v0, "generator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2335
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->simpleBiGenerator(Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/functions/BiFunction;
    move-result-object p1
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "initialState",
      "generator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "S:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TS;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TS;",
      "Lio/reactivex/rxjava3/core/Emitter<",
      "TT;>;TS;>;)",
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
  .line 2367
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static generate(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "initialState",
      "generator",
      "disposeState"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "S:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TS;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TS;",
      "Lio/reactivex/rxjava3/core/Emitter<",
      "TT;>;TS;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TS;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 2402
    const-string v0, "initialState is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2403
    const-string v0, "generator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2404
    const-string v0, "disposeState is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2405
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableGenerate;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableGenerate;-><init>(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/functions/Consumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static interval(JJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "initialDelay",
      "period",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 2433
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v5
    move-wide v0, p0
    move-wide v2, p2
    move-object v4, p4
    invoke-static/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->interval(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static interval(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "initialDelay",
      "period",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 2463
    const-string v0, "unit is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2464
    const-string v0, "scheduler is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2466
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInterval;
    const-wide/16 v1, 0
    invoke-static { v1, v2, p0, p1 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide p0
    invoke-static { v1, v2, p2, p3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v4
    move-object v1, v0
    move-wide v2, p0
    move-object v6, p4
    move-object v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInterval;-><init>(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static interval(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "period",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 9
  .line 2490
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v5
    move-wide v0, p0
    move-wide v2, p0
    move-object v4, p2
    invoke-static/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->interval(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static interval(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "period",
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 10
    move-wide v0, p0
    move-wide v2, p0
    move-object v4, p2
    move-object v5, p3
  .line 2517
    invoke-static/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->interval(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static intervalRange(JJJJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "start",
      "count",
      "initialDelay",
      "period",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJJJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 19
  .line 2545
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v9
    move-wide v0, p0
    move-wide v2, p2
    move-wide v4, p4
    move-wide/from16 v6, p6
    move-object/from16 v8, p8
    invoke-static/range { v0 .. v9 }, Lio/reactivex/rxjava3/core/Observable;->intervalRange(JJJJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public static intervalRange(JJJJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "start",
      "count",
      "initialDelay",
      "period",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJJJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 26
    move-wide/from16 v0, p2
    move-wide/from16 v2, p4
    move-object/from16 v9, p8
    move-object/from16 v10, p9
    const-wide/16 v4, 0
    cmp-long v6, v0, v4
    if-ltz v6, :L3
    if-nez v6, :L0
  .line 2578
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-virtual { v0, v2, v3, v9, v10 }, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
  :L0
    const-wide/16 v6, 1
    sub-long/2addr v0, v6
    add-long v6, p0, v0
    cmp-long v0, p0, v4
    if-lez v0, :L2
    cmp-long v0, v6, v4
    if-ltz v0, :L1
    goto :L2
  :L1
  .line 2583
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Overflow! start + count is bigger than Long.MAX_VALUE"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 2585
    const-string v0, "unit is null"
    invoke-static { v9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2586
    const-string v0, "scheduler is null"
    invoke-static { v10, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2588
    new-instance v11, Lio/reactivex/rxjava3/internal/operators/observable/ObservableIntervalRange;
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v12
    move-wide/from16 v0, p6
    invoke-static { v4, v5, v0, v1 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v14
    move-object v0, v11
    move-wide/from16 v1, p0
    move-wide v3, v6
    move-wide v5, v12
    move-wide v7, v14
    move-object/from16 v9, p8
    move-object/from16 v10, p9
    invoke-direct/range { v0 .. v10 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableIntervalRange;-><init>(JJJJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v11 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
  :L3
  .line 2574
    new-instance v2, Ljava/lang/IllegalArgumentException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "count >= 0 required but it was "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v2
.end method

.method public static just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 2624
    const-string v0, "item is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2625
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableJust;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableJust;-><init>(Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "item1",
      "item2"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;)",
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
  .line 2651
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2652
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2654
    filled-new-array { p0, p1 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "item1",
      "item2",
      "item3"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 2682
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2683
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2684
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2686
    filled-new-array { p0, p1, p2 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "item1",
      "item2",
      "item3",
      "item4"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;)",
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
  .line 2716
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2717
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2718
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2719
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2721
    filled-new-array { p0, p1, p2, p3 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "item1",
      "item2",
      "item3",
      "item4",
      "item5"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 2754
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2755
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2756
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2757
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2758
    const-string v0, "item5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2760
    filled-new-array { p0, p1, p2, p3, p4 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
      "item1",
      "item2",
      "item3",
      "item4",
      "item5",
      "item6"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 7
  .line 2795
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2796
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2797
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2798
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2799
    const-string v0, "item5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2800
    const-string v0, "item6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2802
    filled-new-array/range { p0 .. p5 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
      "item1",
      "item2",
      "item3",
      "item4",
      "item5",
      "item6",
      "item7"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 8
  .line 2840
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2841
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2842
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2843
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2844
    const-string v0, "item5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2845
    const-string v0, "item6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2846
    const-string v0, "item7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2848
    filled-new-array/range { p0 .. p6 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
      "item1",
      "item2",
      "item3",
      "item4",
      "item5",
      "item6",
      "item7",
      "item8"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;TT;TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 2888
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2889
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2890
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2891
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2892
    const-string v0, "item5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2893
    const-string v0, "item6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2894
    const-string v0, "item7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2895
    const-string v0, "item8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2897
    filled-new-array/range { p0 .. p7 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
      "item1",
      "item2",
      "item3",
      "item4",
      "item5",
      "item6",
      "item7",
      "item8",
      "item9"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;TT;TT;TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 2939
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2940
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2941
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2942
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2943
    const-string v0, "item5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2944
    const-string v0, "item6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2945
    const-string v0, "item7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2946
    const-string v0, "item8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2947
    const-string v0, "item9 is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2949
    filled-new-array/range { p0 .. p8 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static just(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
      "item1",
      "item2",
      "item3",
      "item4",
      "item5",
      "item6",
      "item7",
      "item8",
      "item9",
      "item10"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;TT;TT;TT;TT;TT;TT;TT;TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 2994
    const-string v0, "item1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2995
    const-string v0, "item2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2996
    const-string v0, "item3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2997
    const-string v0, "item4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2998
    const-string v0, "item5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 2999
    const-string v0, "item6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3000
    const-string v0, "item7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3001
    const-string v0, "item8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3002
    const-string v0, "item9 is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3003
    const-string v0, "item10 is null"
    invoke-static { p9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3005
    filled-new-array/range { p0 .. p9 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 8
  .line 3231
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3232
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v3
    const v5, 2147483647
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    const/4 v4, 0
    move-object v1, v0
    move-object v2, p0
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ZII)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 3280
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3281
    const-string v0, "maxConcurrency"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 3282
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v3
    const/4 v4, 0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v1, v0
    move-object v2, p0
    move v5, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ZII)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3325
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3326
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3327
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 v0, 0
    const/4 v1, 2
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3374
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3375
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3376
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3377
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 0
    const/4 v0, 3
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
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
  .line 3426
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3427
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3428
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3429
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3430
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 0
    const/4 p3, 4
    invoke-virtual { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 2
  .line 3143
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Ljava/lang/Iterable;I)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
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
  .line 3189
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static merge(Ljava/lang/Iterable;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;II)",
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
  .line 3053
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p0, v0, v1, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs mergeArray(II[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "maxConcurrency",
      "bufferSize",
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(II[",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 5
  .line 3102
    invoke-static { p2 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { p2, v0, v1, p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs mergeArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 3472
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    array-length p0, p0
    invoke-virtual { v0, v1, p0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs mergeArrayDelayError(II[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "maxConcurrency",
      "bufferSize",
      "sources"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(II[",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 5
  .line 3582
    invoke-static { p2 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p2
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p2, v0, v1, p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs mergeArrayDelayError([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 4
  .line 3853
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 1
    array-length p0, p0
    invoke-virtual { v0, v1, v2, p0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 8
  .line 3651
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3652
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v3
    const v5, 2147483647
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    const/4 v4, 1
    move-object v1, v0
    move-object v2, p0
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ZII)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 3690
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3691
    const-string v0, "maxConcurrency"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 3692
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v3
    const/4 v4, 1
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v1, v0
    move-object v2, p0
    move v5, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ZII)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3728
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3729
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3730
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 v0, 1
    const/4 v1, 2
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3770
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3771
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3772
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3773
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 1
    const/4 v0, 3
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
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
  .line 3815
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3816
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3817
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3818
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 3819
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    const/4 p2, 1
    const/4 p3, 4
    invoke-virtual { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 3505
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Ljava/lang/Iterable;I)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 3618
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static mergeDelayError(Ljava/lang/Iterable;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "sources",
      "maxConcurrency",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;II)",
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
  .line 3543
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static never()Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 1
  .line 3877
    sget-object v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableNever;->INSTANCE:Lio/reactivex/rxjava3/core/Observable;
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public static range(II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "start",
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    if-ltz p1, :L3
    if-nez p1, :L0
  .line 3907
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
    const/4 v0, 1
    if-ne p1, v0, :L1
  .line 3910
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L1
    int-to-long v0, p0
    add-int/lit8 v2, p1, -1
    int-to-long v2, v2
    add-long/2addr v0, v2
    const-wide/32 v2, 2147483647
    cmp-long v0, v0, v2
    if-gtz v0, :L2
  .line 3915
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRange;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRange;-><init>(II)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L2
  .line 3913
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Integer overflow"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 3904
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "count >= 0 required but it was "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static rangeLong(JJ)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "start",
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
    const-wide/16 v0, 0
    cmp-long v2, p2, v0
    if-ltz v2, :L4
    if-nez v2, :L0
  .line 3946
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
    const-wide/16 v2, 1
    cmp-long v4, p2, v2
    if-nez v4, :L1
  .line 3950
    invoke-static { p0, p1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p0
    invoke-static { p0 }, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L1
    sub-long v2, p2, v2
    add-long/2addr v2, p0
    cmp-long v4, p0, v0
    if-lez v4, :L3
    cmp-long v0, v2, v0
    if-ltz v0, :L2
    goto :L3
  :L2
  .line 3955
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Overflow! start + count is bigger than Long.MAX_VALUE"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 3958
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRangeLong;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRangeLong;-><init>(JJ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L4
  .line 3942
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "count >= 0 required but it was "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2, p3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Single;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 4
  .line 3985
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->equalsPredicate()Lio/reactivex/rxjava3/functions/BiPredicate;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-static { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiPredicate;I)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;I)",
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
  .line 4087
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->equalsPredicate()Lio/reactivex/rxjava3/functions/BiPredicate;
    move-result-object v0
    invoke-static { p0, p1, v0, p2 }, Lio/reactivex/rxjava3/core/Observable;->sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiPredicate;I)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "isEqual"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/functions/BiPredicate<",
      "-TT;-TT;>;)",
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
  .line 4017
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiPredicate;I)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static sequenceEqual(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiPredicate;I)Lio/reactivex/rxjava3/core/Single;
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
      "isEqual",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/functions/BiPredicate<",
      "-TT;-TT;>;I)",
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
  .registers 5
  .line 4052
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4053
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4054
    const-string v0, "isEqual is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4055
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 4056
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSequenceEqualSingle;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSequenceEqualSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiPredicate;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p0
    return-object p0
.end method

.method public static switchOnNext(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 2
  .line 4157
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->switchOnNext(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static switchOnNext(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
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
  .line 4123
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4124
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 4125
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 0
    invoke-direct { v0, p0, v1, p1, v2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static switchOnNextDelayError(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 2
  .line 4191
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-static { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->switchOnNextDelayError(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static switchOnNextDelayError(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sources",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;I)",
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
  .line 4229
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4230
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 4231
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    const/4 v2, 1
    invoke-direct { v0, p0, v1, p1, v2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method private timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "fallback",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .registers 14
  .line 14713
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14714
    const-string v0, "scheduler is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14715
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimeoutTimed;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p5
    move-object v7, p4
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimeoutTimed;-><init>(Lio/reactivex/rxjava3/core/Observable;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method private timeout0(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "firstTimeoutIndicator",
      "itemTimeoutIndicator",
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .registers 5
  .line 14723
    const-string v0, "itemTimeoutIndicator is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14724
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimeout;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimeout;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public static timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 4255
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-static { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 7
  .line 4283
    const-string v0, "unit is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4284
    const-string v0, "scheduler is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4286
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimer;
    const-wide/16 v1, 0
    invoke-static { p0, p1, v1, v2 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide p0
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimer;-><init>(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static unsafeCreate(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .registers 2
  .line 4309
    const-string v0, "onSubscribe is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4310
    instance-of v0, p0, Lio/reactivex/rxjava3/core/Observable;
    if-nez v0, :L0
  .line 4313
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromUnsafeSource;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromUnsafeSource;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 4311
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "unsafeCreate(Observable) should be upgraded"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static using(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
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
      "D:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+TD;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TD;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TD;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 4346
    invoke-static { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->using(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static using(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "D:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+TD;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TD;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TD;>;Z)",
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
  .line 4385
    const-string v0, "resourceSupplier is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4386
    const-string v0, "sourceSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4387
    const-string v0, "resourceCleanup is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4388
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableUsing;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableUsing;-><init>(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Consumer;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .registers 2
  .line 4408
    const-string v0, "source is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4409
    instance-of v0, p0, Lio/reactivex/rxjava3/core/Observable;
    if-eqz v0, :L0
  .line 4410
    check-cast p0, Lio/reactivex/rxjava3/core/Observable;
    invoke-static { p0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 4412
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromUnsafeSource;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFromUnsafeSource;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function9;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT8;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT9;>;",
      "Lio/reactivex/rxjava3/functions/Function9<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;-TT8;-TT9;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 5229
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5230
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5231
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5232
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5233
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5234
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5235
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5236
    const-string v0, "source8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5237
    const-string v0, "source9 is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5238
    const-string/jumbo v0, "zipper is null"
    invoke-static { p9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5239
    invoke-static { p9 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function9;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p9
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array/range { p0 .. p8 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p9, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function8;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT8;>;",
      "Lio/reactivex/rxjava3/functions/Function8<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;-TT8;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 5141
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5142
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5143
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5144
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5145
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5146
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5147
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5148
    const-string v0, "source8 is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5149
    const-string/jumbo v0, "zipper is null"
    invoke-static { p8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5150
    invoke-static { p8 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function8;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p8
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array/range { p0 .. p7 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p8, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function7;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT7;>;",
      "Lio/reactivex/rxjava3/functions/Function7<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;-TT7;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 5057
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5058
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5059
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5060
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5061
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5062
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5063
    const-string v0, "source7 is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5064
    const-string/jumbo v0, "zipper is null"
    invoke-static { p7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5065
    invoke-static { p7 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function7;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p7
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array/range { p0 .. p6 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p7, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function6;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT6;>;",
      "Lio/reactivex/rxjava3/functions/Function6<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;-TT6;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 8
  .line 4977
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4978
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4979
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4980
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4981
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4982
    const-string v0, "source6 is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4983
    const-string/jumbo v0, "zipper is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4984
    invoke-static { p6 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function6;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p6
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array/range { p0 .. p5 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p6, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT5;>;",
      "Lio/reactivex/rxjava3/functions/Function5<",
      "-TT1;-TT2;-TT3;-TT4;-TT5;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 7
  .line 4903
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4904
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4905
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4906
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4907
    const-string v0, "source5 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4908
    const-string/jumbo v0, "zipper is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4909
    invoke-static { p5 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p5
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array { p0, p1, p2, p3, p4 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p5, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT4;>;",
      "Lio/reactivex/rxjava3/functions/Function4<",
      "-TT1;-TT2;-TT3;-TT4;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 4832
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4833
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4834
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4835
    const-string v0, "source4 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4836
    const-string/jumbo v0, "zipper is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4837
    invoke-static { p4 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p4
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array { p0, p1, p2, p3 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p4, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT3;>;",
      "Lio/reactivex/rxjava3/functions/Function3<",
      "-TT1;-TT2;-TT3;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 4765
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4766
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4767
    const-string v0, "source3 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4768
    const-string/jumbo v0, "zipper is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4769
    invoke-static { p3 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p3
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array { p0, p1, p2 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p3, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT1;-TT2;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 4585
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4586
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4587
    const-string/jumbo v0, "zipper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4588
    invoke-static { p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p2
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    const/4 p1, 0
    invoke-static { p2, p1, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "zipper",
      "delayError"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT1;-TT2;+TR;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 4643
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4644
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4645
    const-string/jumbo v0, "zipper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4646
    invoke-static { p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p2
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p2, p3, v0, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;ZI)Lio/reactivex/rxjava3/core/Observable;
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
      "zipper",
      "delayError",
      "bufferSize"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT2;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT1;-TT2;+TR;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 4703
    const-string v0, "source1 is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4704
    const-string v0, "source2 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4705
    const-string/jumbo v0, "zipper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4706
    invoke-static { p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p2
    filled-new-array { p0, p1 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p0
    invoke-static { p2, p3, p4, p0 }, Lio/reactivex/rxjava3/core/Observable;->zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 4465
    const-string/jumbo v0, "zipper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4466
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4467
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZip;
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    const/4 v6, 0
    const/4 v2, 0
    move-object v1, v0
    move-object v3, p0
    move-object v4, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZip;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static zip(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "sources",
      "zipper",
      "delayError",
      "bufferSize"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "+TR;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 4528
    const-string/jumbo v0, "zipper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4529
    const-string v0, "sources is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 4530
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 4531
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZip;
    const/4 v2, 0
    move-object v1, v0
    move-object v3, p0
    move-object v4, p1
    move v5, p3
    move v6, p2
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZip;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public static varargs zipArray(Lio/reactivex/rxjava3/functions/Function;ZI[Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "zipper",
      "delayError",
      "bufferSize",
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
      "+TR;>;ZI[",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 11
  .line 5302
    const-string v0, "sources is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5303
    array-length v0, p3
    if-nez v0, :L0
  .line 5304
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
  :L0
  .line 5306
    const-string/jumbo v0, "zipper is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5307
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 5308
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZip;
    const/4 v3, 0
    move-object v1, v0
    move-object v2, p3
    move-object v4, p0
    move v5, p2
    move v6, p1
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZip;-><init>([Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    return-object p0
.end method

.method public final all(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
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
  .line 5335
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5336
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAllSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAllSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final ambWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 5360
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v0, 2
  .line 5361
    new-array v0, v0, [Lio/reactivex/rxjava3/core/ObservableSource;
    const/4 v1, 0
    aput-object p0, v0, v1
    const/4 v1, 1
    aput-object p1, v0, v1
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Observable;->ambArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final any(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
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
  .line 5388
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5389
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAnySingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableAnySingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final blockingFirst()Ljava/lang/Object;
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
  .line 5415
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingFirstObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingFirstObserver;-><init>()V
  .line 5416
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
  .line 5417
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingFirstObserver;->blockingGet()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 5421
    new-instance v0, Ljava/util/NoSuchElementException;
    invoke-direct { v0 }, Ljava/util/NoSuchElementException;-><init>()V
    throw v0
.end method

.method public final blockingFirst(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)TT;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5449
    const-string v0, "defaultItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5450
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingFirstObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingFirstObserver;-><init>()V
  .line 5451
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
  .line 5452
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingFirstObserver;->blockingGet()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    move-object p1, v0
  :L0
    return-object p1
.end method

.method public final blockingForEach(Lio/reactivex/rxjava3/functions/Consumer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNext"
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
  .line 5490
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->blockingForEach(Lio/reactivex/rxjava3/functions/Consumer;I)V
    return-void
.end method

.method public final blockingForEach(Lio/reactivex/rxjava3/functions/Consumer;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onNext",
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;I)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .catchall { :L1 .. :L2 } :L3
  .registers 4
  .line 5530
    const-string v0, "onNext is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5531
    invoke-virtual { p0, p2 }, Lio/reactivex/rxjava3/core/Observable;->blockingIterable(I)Ljava/lang/Iterable;
    move-result-object p2
    invoke-interface { p2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
  .line 5532
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
  :L1
  .line 5534
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    invoke-interface { p1, v0 }, Lio/reactivex/rxjava3/functions/Consumer;->accept(Ljava/lang/Object;)V
  :L2
    goto :L0
  :L3
    move-exception p1
  .line 5536
    invoke-static { p1 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->throwIfFatal(Ljava/lang/Throwable;)V
  .line 5537
    check-cast p2, Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-interface { p2 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
  .line 5538
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/util/ExceptionHelper;->wrapOrThrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object p1
    throw p1
  :L4
    return-void
.end method

.method public final blockingIterable()Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Iterable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5561
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->blockingIterable(I)Ljava/lang/Iterable;
    move-result-object v0
    return-object v0
.end method

.method public final blockingIterable(I)Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/lang/Iterable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5584
    const-string v0, "capacityHint"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 5585
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableIterable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableIterable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;I)V
    return-object v0
.end method

.method public final blockingLast()Ljava/lang/Object;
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
  .line 5611
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingLastObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingLastObserver;-><init>()V
  .line 5612
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
  .line 5613
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingLastObserver;->blockingGet()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 5617
    new-instance v0, Ljava/util/NoSuchElementException;
    invoke-direct { v0 }, Ljava/util/NoSuchElementException;-><init>()V
    throw v0
.end method

.method public final blockingLast(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)TT;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5645
    const-string v0, "defaultItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5646
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/BlockingLastObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingLastObserver;-><init>()V
  .line 5647
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
  .line 5648
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/observers/BlockingLastObserver;->blockingGet()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    move-object p1, v0
  :L0
    return-object p1
.end method

.method public final blockingLatest()Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Iterable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5675
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableLatest;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableLatest;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    return-object v0
.end method

.method public final blockingMostRecent(Ljava/lang/Object;)Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "initialItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
      "Ljava/lang/Iterable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5699
    const-string v0, "initialItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5700
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableMostRecent;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableMostRecent;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;)V
    return-object v0
.end method

.method public final blockingNext()Ljava/lang/Iterable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Iterable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5720
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableNext;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/BlockingObservableNext;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    return-object v0
.end method

.method public final blockingSingle()Ljava/lang/Object;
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
  .line 5744
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Observable;->singleElement()Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Maybe;->blockingGet()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 5746
    new-instance v0, Ljava/util/NoSuchElementException;
    invoke-direct { v0 }, Ljava/util/NoSuchElementException;-><init>()V
    throw v0
.end method

.method public final blockingSingle(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)TT;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5777
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->single(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Single;->blockingGet()Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final blockingStream()Ljava/util/stream/Stream;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/stream/Stream<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 16857
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->blockingStream(I)Ljava/util/stream/Stream;
    move-result-object v0
    return-object v0
.end method

.method public final blockingStream(I)Ljava/util/stream/Stream;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/stream/Stream<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16890
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->blockingIterable(I)Ljava/lang/Iterable;
    move-result-object p1
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v0, 0
  .line 16891
    invoke-static { p1, v0 }, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;
    move-result-object v1
    invoke-static { v1, v0 }, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;
    move-result-object v0
    check-cast p1, Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    new-instance v1, Lio/reactivex/rxjava3/core/Flowable$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1 }, Lio/reactivex/rxjava3/core/Flowable$$ExternalSyntheticLambda0;-><init>(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .line 16892
    invoke-interface { v0, v1 }, Ljava/util/stream/Stream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;
    move-result-object p1
    check-cast p1, Ljava/util/stream/Stream;
    return-object p1
.end method

.method public final blockingSubscribe()V
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 1
  .line 5826
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBlockingSubscribe;->subscribe(Lio/reactivex/rxjava3/core/ObservableSource;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/core/Observer;)V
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
      "Lio/reactivex/rxjava3/core/Observer<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 5923
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 5924
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBlockingSubscribe;->subscribe(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNext"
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
  .registers 4
  .line 5855
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-static { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBlockingSubscribe;->subscribe(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onNext",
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
  .registers 4
  .line 5878
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-static { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBlockingSubscribe;->subscribe(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    return-void
.end method

.method public final blockingSubscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "onNext",
      "onError",
      "onComplete"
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
      ">;",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 5901
    invoke-static { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBlockingSubscribe;->subscribe(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    return-void
.end method

.method public final buffer(I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 5950
    invoke-virtual { p0, p1, p1 }, Lio/reactivex/rxjava3/core/Observable;->buffer(II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "count",
      "skip"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 5980
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->buffer(IILio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(IILio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "count",
      "skip",
      "bufferSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U::",
      "Ljava/util/Collection<",
      "-TT;>;>(II",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 6015
    const-string v0, "count"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6016
    const-string v0, "skip"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6017
    const-string v0, "bufferSupplier is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6018
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBuffer;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBuffer;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;IILio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(ILio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "count",
      "bufferSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U::",
      "Ljava/util/Collection<",
      "-TT;>;>(I",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;)",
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
  .line 6049
    invoke-virtual { p0, p1, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->buffer(IILio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timespan",
      "timeskip",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 14
  .line 6080
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v6
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v7
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    move-object v5, p5
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->buffer(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "timeskip",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 15
  .line 6114
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v7
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    move-object v5, p5
    move-object v6, p6
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->buffer(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "timeskip",
      "unit",
      "scheduler",
      "bufferSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U::",
      "Ljava/util/Collection<",
      "-TT;>;>(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 20
  .line 6152
    const-string v0, "unit is null"
    move-object/from16 v7, p5
    invoke-static { v7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6153
    const-string v0, "scheduler is null"
    move-object/from16 v8, p6
    invoke-static { v8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6154
    const-string v0, "bufferSupplier is null"
    move-object/from16 v9, p7
    invoke-static { v9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6155
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferTimed;
    const v10, 2147483647
    const/4 v11, 0
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    invoke-direct/range { v1 .. v11 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/functions/Supplier;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final buffer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "timespan",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 10
  .line 6185
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const v5, 2147483647
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JLjava/util/concurrent/TimeUnit;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timespan",
      "unit",
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 6219
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timespan",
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
  .line 6337
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v6
    const/4 v7, 0
    const v5, 2147483647
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ILio/reactivex/rxjava3/functions/Supplier;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "unit",
      "scheduler",
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 6255
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v6
    const/4 v7, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    move v5, p5
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ILio/reactivex/rxjava3/functions/Supplier;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ILio/reactivex/rxjava3/functions/Supplier;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "timespan",
      "unit",
      "scheduler",
      "count",
      "bufferSupplier",
      "restartTimerOnMaxSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U::",
      "Ljava/util/Collection<",
      "-TT;>;>(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "I",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 20
  .line 6301
    const-string v0, "unit is null"
    move-object v7, p3
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6302
    const-string v0, "scheduler is null"
    move-object/from16 v8, p4
    invoke-static { v8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6303
    const-string v0, "bufferSupplier is null"
    move-object/from16 v9, p6
    invoke-static { v9, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6304
    const-string v0, "count"
    move/from16 v10, p5
    invoke-static { v10, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6305
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferTimed;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p1
    move/from16 v11, p7
    invoke-direct/range { v1 .. v11 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/functions/Supplier;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final buffer(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "boundaryIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<B:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TB;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 6442
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->buffer(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "boundaryIndicator",
      "initialCapacity"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<B:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TB;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 6476
    const-string v0, "initialCapacity"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6477
    invoke-static { p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->createArrayList(I)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->buffer(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "openingIndicator",
      "closingIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<TOpening:",
      "Ljava/lang/Object;",
      "TClosing:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TTOpening;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TTOpening;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TTClosing;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 6370
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->buffer(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "openingIndicator",
      "closingIndicator",
      "bufferSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<TOpening:",
      "Ljava/lang/Object;",
      "TClosing:",
      "Ljava/lang/Object;",
      "U::",
      "Ljava/util/Collection<",
      "-TT;>;>(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TTOpening;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TTOpening;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TTClosing;>;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 6408
    const-string v0, "openingIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6409
    const-string v0, "closingIndicator is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6410
    const-string v0, "bufferSupplier is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6411
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferBoundary;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferBoundary;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final buffer(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "boundaryIndicator",
      "bufferSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<B:",
      "Ljava/lang/Object;",
      "U::",
      "Ljava/util/Collection<",
      "-TT;>;>(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TB;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 6512
    const-string v0, "boundaryIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6513
    const-string v0, "bufferSupplier is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6514
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferExactBoundary;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableBufferExactBoundary;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final cache()Lio/reactivex/rxjava3/core/Observable;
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
    const/16 v0, 16
  .line 6570
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->cacheWithInitialCapacity(I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final cacheWithInitialCapacity(I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "initialCapacity"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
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
  .line 6631
    const-string v0, "initialCapacity"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6632
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCache;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCache;-><init>(Lio/reactivex/rxjava3/core/Observable;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final cast(Ljava/lang/Class;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 6657
    const-string v0, "clazz is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6658
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->castFunction(Ljava/lang/Class;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final collect(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "initialItemSupplier",
      "collector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+TU;>;",
      "Lio/reactivex/rxjava3/functions/BiConsumer<",
      "-TU;-TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 6691
    const-string v0, "initialItemSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6692
    const-string v0, "collector is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6693
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCollectSingle;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCollectSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final collect(Ljava/util/stream/Collector;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "collector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      "A:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/stream/Collector<",
      "TT;TA;TR;>;)",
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
  .line 16642
    const-string v0, "collector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16643
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableCollectWithCollectorSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableCollectWithCollectorSingle;-><init>(Lio/reactivex/rxjava3/core/Observable;Ljava/util/stream/Collector;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final collectInto(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "initialItem",
      "collector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(TU;",
      "Lio/reactivex/rxjava3/functions/BiConsumer<",
      "-TU;-TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TU;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 6726
    const-string v0, "initialItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6727
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justSupplier(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p1
    invoke-virtual { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->collect(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final compose(Lio/reactivex/rxjava3/core/ObservableTransformer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "composer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableTransformer<",
      "-TT;+TR;>;)",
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
  .line 6755
    const-string v0, "composer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lio/reactivex/rxjava3/core/ObservableTransformer;
    invoke-interface { p1, p0 }, Lio/reactivex/rxjava3/core/ObservableTransformer;->apply(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p1
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Observable;->wrap(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 2
  .line 6786
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "bufferSize"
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
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 6820
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6821
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6822
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    if-eqz v0, :L1
  .line 6824
    move-object p2, p0
    check-cast p2, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    invoke-interface { p2 }, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;->get()Ljava/lang/Object;
    move-result-object p2
    if-nez p2, :L0
  .line 6826
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 6828
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScalarXMap;->scalarXMap(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 6830
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;
    sget-object v1, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMap(Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "bufferSize",
      "scheduler"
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
      "+TR;>;>;I",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 11
  .line 6865
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6866
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6867
    const-string v0, "scheduler is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6868
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapScheduler;
    sget-object v5, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move v4, p2
    move-object v6, p3
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapScheduler;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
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
  .registers 3
    const/4 v0, 2
  .line 7135
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMapCompletable(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapCompletable(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Completable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ">;I)",
      "Lio/reactivex/rxjava3/core/Completable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 7163
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7164
    const-string v0, "capacityHint"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7165
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapCompletable;
    sget-object v1, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, p1, v1, p2 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapCompletable;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapCompletableDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;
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
  .registers 4
    const/4 v0, 1
    const/4 v1, 2
  .line 7191
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapCompletableDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapCompletableDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Completable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ">;Z)",
      "Lio/reactivex/rxjava3/core/Completable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 2
  .line 7223
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMapCompletableDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapCompletableDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Completable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ">;ZI)",
      "Lio/reactivex/rxjava3/core/Completable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 7258
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7259
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7260
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapCompletable;
    if-eqz p2, :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L1
  :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L1
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapCompletable;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .registers 4
    const/4 v0, 1
  .line 6897
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd",
      "bufferSize"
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
      "+TR;>;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 6933
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6934
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6935
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    if-eqz v0, :L1
  .line 6937
    move-object p2, p0
    check-cast p2, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    invoke-interface { p2 }, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;->get()Ljava/lang/Object;
    move-result-object p2
    if-nez p2, :L0
  .line 6939
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 6941
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScalarXMap;->scalarXMap(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 6943
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;
    if-eqz p2, :L2
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L3
  :L2
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L3
    invoke-direct { v0, p0, p1, p3, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapDelayError(Lio/reactivex/rxjava3/functions/Function;ZILio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd",
      "bufferSize",
      "scheduler"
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
      "+TR;>;>;ZI",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
  .line 6978
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6979
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 6980
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 6981
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapScheduler;
    if-eqz p2, :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L1
  :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L1
    move-object v5, p2
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move v4, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapScheduler;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ILio/reactivex/rxjava3/internal/util/ErrorMode;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapEager(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .registers 4
    const v0, 2147483647
  .line 7008
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEager(Lio/reactivex/rxjava3/functions/Function;II)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapEager(Lio/reactivex/rxjava3/functions/Function;II)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "maxConcurrency",
      "bufferSize"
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
      "+TR;>;>;II)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 7039
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7040
    const-string v0, "maxConcurrency"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7041
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7042
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapEager;
    sget-object v4, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move v5, p2
    move v6, p3
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapEager;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;II)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd"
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
      "+TR;>;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
    const v0, 2147483647
  .line 7073
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, p2, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapEagerDelayError(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd",
      "maxConcurrency",
      "bufferSize"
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
      "+TR;>;>;ZII)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 12
  .line 7109
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7110
    const-string v0, "maxConcurrency"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7111
    const-string v0, "bufferSize"
    invoke-static { p4, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7112
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapEager;
    if-eqz p2, :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L1
  :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L1
    move-object v4, p2
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move v5, p3
    move v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatMapEager;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;II)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapIterable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 7287
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7288
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlattenIterable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlattenIterable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapMaybe(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 2
  .line 7316
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMapMaybe(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapMaybe(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "bufferSize"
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
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 7347
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7348
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7349
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapMaybe;
    sget-object v1, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, p1, v1, p2 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapMaybe;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapMaybeDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 1
    const/4 v1, 2
  .line 7377
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapMaybeDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapMaybeDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd"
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
      "+TR;>;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 2
  .line 7411
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMapMaybeDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapMaybeDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd",
      "bufferSize"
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
      "+TR;>;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 7447
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7448
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7449
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapMaybe;
    if-eqz p2, :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L1
  :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L1
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapMaybe;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapSingle(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 2
  .line 7477
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMapSingle(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapSingle(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "bufferSize"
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
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 7508
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7509
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7510
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapSingle;
    sget-object v1, Lio/reactivex/rxjava3/internal/util/ErrorMode;->IMMEDIATE:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    invoke-direct { v0, p0, p1, v1, p2 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 1
    const/4 v1, 2
  .line 7538
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd"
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
      "+TR;>;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 2
  .line 7572
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "tillTheEnd",
      "bufferSize"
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
      "+TR;>;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 7608
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7609
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 7610
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapSingle;
    if-eqz p2, :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->END:Lio/reactivex/rxjava3/internal/util/ErrorMode;
    goto :L1
  :L0
    sget-object p2, Lio/reactivex/rxjava3/internal/util/ErrorMode;->BOUNDARY:Lio/reactivex/rxjava3/internal/util/ErrorMode;
  :L1
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableConcatMapSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/internal/util/ErrorMode;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatMapStream(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .registers 2
  .line 16940
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->flatMapStream(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatWith(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 7702
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7703
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatWithCompletable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatWithCompletable;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/CompletableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatWith(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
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
  .line 7679
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7680
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatWithMaybe;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatWithMaybe;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/MaybeSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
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
  .line 7633
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7634
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final concatWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 7656
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7657
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatWithSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableConcatWithSingle;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 7726
    const-string v0, "item is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7727
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->equalsWith(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->any(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final count()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 7747
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCountSingle;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableCountSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final debounce(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 5
  .line 7821
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->debounce(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final debounce(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
  .line 7862
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7863
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7864
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDebounceTimed;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDebounceTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final debounce(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "debounceIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;>;)",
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
  .line 7781
    const-string v0, "debounceIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7782
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDebounce;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDebounce;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final defaultIfEmpty(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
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
  .line 7887
    const-string v0, "defaultItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7888
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->switchIfEmpty(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 10
  .line 7946
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 8002
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 8032
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8033
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8035
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDelay;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDelay;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delay(JLjava/util/concurrent/TimeUnit;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 7975
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delay(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "subscriptionIndicator",
      "itemDelayIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;)",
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
  .line 8071
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->delaySubscription(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->delay(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delay(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "itemDelayIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;>;)",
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
  .line 7918
    const-string v0, "itemDelayIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 7919
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->itemDelay(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 5
  .line 8120
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->delaySubscription(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 8147
    invoke-static { p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->delaySubscription(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final delaySubscription(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8095
    const-string v0, "subscriptionIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8096
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDelaySubscriptionOther;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDelaySubscriptionOther;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final dematerialize(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8201
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8202
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDematerialize;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDematerialize;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final distinct()Lio/reactivex/rxjava3/core/Observable;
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
  .registers 3
  .line 8239
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->createHashSet()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->distinct(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final distinct(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "keySelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;TK;>;)",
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
  .line 8281
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->createHashSet()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->distinct(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final distinct(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "keySelector",
      "collectionSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;TK;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
      "Ljava/util/Collection<",
      "-TK;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 8314
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8315
    const-string v0, "collectionSupplier is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8316
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDistinct;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDistinct;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final distinctUntilChanged()Lio/reactivex/rxjava3/core/Observable;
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
  .line 8353
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->distinctUntilChanged(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final distinctUntilChanged(Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "comparer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BiPredicate<",
      "-TT;-TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 8431
    const-string v0, "comparer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8432
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDistinctUntilChanged;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    invoke-direct { v0, p0, v1, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDistinctUntilChanged;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiPredicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final distinctUntilChanged(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "keySelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;TK;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 8396
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8397
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDistinctUntilChanged;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->equalsPredicate()Lio/reactivex/rxjava3/functions/BiPredicate;
    move-result-object v1
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDistinctUntilChanged;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiPredicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doAfterNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onAfterNext"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;)",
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
  .line 8458
    const-string v0, "onAfterNext is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8459
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoAfterNext;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoAfterNext;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Consumer;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doAfterTerminate(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8483
    const-string v0, "onAfterTerminate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8484
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-direct { p0, v0, v1, v2, p1 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doFinally(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8512
    const-string v0, "onFinally is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8513
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoFinally;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoFinally;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnComplete(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onComplete"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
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
  .line 8563
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-direct { p0, v0, v1, p1, v2 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnDispose(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8541
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->doOnLifecycle(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnEach(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observer<",
      "-TT;>;)",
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
  .line 8646
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8648
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->observerOnNext(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
  .line 8649
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->observerOnError(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
  .line 8650
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->observerOnComplete(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/functions/Action;
    move-result-object p1
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
  .line 8647
    invoke-direct { p0, v0, v1, p1, v2 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnEach(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNotification"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Lio/reactivex/rxjava3/core/Notification<",
      "TT;>;>;)",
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
  .line 8611
    const-string v0, "onNotification is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8613
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->notificationOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
  .line 8614
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->notificationOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
  .line 8615
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->notificationOnComplete(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/functions/Action;
    move-result-object p1
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
  .line 8612
    invoke-direct { p0, v0, v1, p1, v2 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8677
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-direct { p0, v0, p1, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnLifecycle(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 8702
    const-string v0, "onSubscribe is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8703
    const-string v0, "onDispose is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8704
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoOnLifecycle;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDoOnLifecycle;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNext"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-TT;>;)",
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
  .line 8726
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-direct { p0, p1, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnSubscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8751
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->doOnLifecycle(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final doOnTerminate(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8778
    const-string v0, "onTerminate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8779
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
  .line 8780
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->actionConsumer(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
  .line 8779
    invoke-direct { p0, v0, v1, p1, v2 }, Lio/reactivex/rxjava3/core/Observable;->doOnEach(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final elementAt(J)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Lio/reactivex/rxjava3/core/Maybe<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L0
  .line 8808
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableElementAtMaybe;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableElementAtMaybe;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;J)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
  :L0
  .line 8806
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "index >= 0 required but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final elementAt(JLjava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "index",
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JTT;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L0
  .line 8838
    const-string v0, "defaultItem is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8839
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableElementAtSingle;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableElementAtSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
  :L0
  .line 8836
    new-instance p3, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "index >= 0 required but it was "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p3, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p3
.end method

.method public final elementAtOrError(J)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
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
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L0
  .line 8866
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableElementAtSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableElementAtSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
  :L0
  .line 8864
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "index >= 0 required but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 8889
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 8890
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFilter;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFilter;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final first(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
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
    const-wide/16 v0, 0
  .line 8933
    invoke-virtual { p0, v0, v1, p1 }, Lio/reactivex/rxjava3/core/Observable;->elementAt(JLjava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final firstElement()Lio/reactivex/rxjava3/core/Maybe;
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
  .registers 3
    const-wide/16 v0, 0
  .line 8910
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->elementAt(J)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    return-object v0
.end method

.method public final firstOrError()Lio/reactivex/rxjava3/core/Single;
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
  .registers 3
    const-wide/16 v0, 0
  .line 8953
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->elementAtOrError(J)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final firstOrErrorStage()Ljava/util/concurrent/CompletionStage;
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
  .line 16772
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableFirstStageObserver;
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableFirstStageObserver;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/CompletionStage;
    return-object v0
.end method

.method public final firstStage(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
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
  .line 16677
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableFirstStageObserver;
    const/4 v1, 1
    invoke-direct { v0, v1, p1 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableFirstStageObserver;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object p1
    check-cast p1, Ljava/util/concurrent/CompletionStage;
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 0
  .line 8979
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "maxConcurrency"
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
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 9201
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, v0, p2, v1 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 9232
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v4
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    const/4 v3, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "combiner",
      "maxConcurrency"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
    const/4 v3, 0
  .line 9384
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v4, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "combiner",
      "delayErrors"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 9266
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v4
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "mapper",
      "combiner",
      "delayErrors",
      "maxConcurrency"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 9305
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZII)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "mapper",
      "combiner",
      "delayErrors",
      "maxConcurrency",
      "bufferSize"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;ZII)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 7
  .line 9346
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9347
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9348
    invoke-static { p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->flatMapWithCombiner(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1, p3, p4, p5 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "onNextMapper",
      "onErrorMapper",
      "onCompleteSupplier"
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
      "+TR;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Ljava/lang/Throwable;",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TR;>;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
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
  .registers 5
  .line 9124
    const-string v0, "onNextMapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9125
    const-string v0, "onErrorMapper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9126
    const-string v0, "onCompleteSupplier is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9127
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMapNotification;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMapNotification;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Observable;->merge(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "onNextMapper",
      "onErrorMapper",
      "onCompleteSupplier",
      "maxConcurrency"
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
      "+TR;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Ljava/lang/Throwable;",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TR;>;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 9167
    const-string v0, "onNextMapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9168
    const-string v0, "onErrorMapper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9169
    const-string v0, "onCompleteSupplier is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9170
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMapNotification;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMapNotification;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0, p4 }, Lio/reactivex/rxjava3/core/Observable;->merge(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "delayErrors"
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
      "+TR;>;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const v0, 2147483647
  .line 9008
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "mapper",
      "delayErrors",
      "maxConcurrency"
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
      "+TR;>;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 9042
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMap(Lio/reactivex/rxjava3/functions/Function;ZII)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "mapper",
      "delayErrors",
      "maxConcurrency",
      "bufferSize"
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
      "+TR;>;>;ZII)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 12
  .line 9079
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9080
    const-string v0, "maxConcurrency"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 9081
    const-string v0, "bufferSize"
    invoke-static { p4, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 9082
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    if-eqz v0, :L1
  .line 9084
    move-object p2, p0
    check-cast p2, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    invoke-interface { p2 }, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;->get()Ljava/lang/Object;
    move-result-object p2
    if-nez p2, :L0
  .line 9086
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 9088
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScalarXMap;->scalarXMap(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 9090
    new-instance v6, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;
    move-object v0, v6
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;ZII)V
    invoke-static { v6 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 0
  .line 9404
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMapCompletable(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapCompletable(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Completable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "delayErrors"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/CompletableSource;",
      ">;Z)",
      "Lio/reactivex/rxjava3/core/Completable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 9426
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9427
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMapCompletableCompletable;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMapCompletableCompletable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapIterable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 9453
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9454
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlattenIterable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlattenIterable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapIterable(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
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
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Ljava/lang/Iterable<",
      "+TU;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TV;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TV;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 10
  .line 9488
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9489
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9490
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->flatMapIntoIterable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object v2
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    const/4 v4, 0
    move-object v1, p0
    move-object v3, p2
    invoke-virtual/range { v1 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;ZII)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapMaybe(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 0
  .line 9511
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMapMaybe(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapMaybe(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "delayErrors"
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
      "+TR;>;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 9535
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9536
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMapMaybe;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMapMaybe;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapSingle(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
    const/4 v0, 0
  .line 9557
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMapSingle(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapSingle(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "delayErrors"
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
      "+TR;>;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 9581
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9582
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMapSingle;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableFlatMapSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final flatMapStream(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 16987
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16988
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableFlatMapStream;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableFlatMapStream;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final forEach(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNext"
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
  .registers 2
  .line 9609
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object p1
    return-object p1
.end method

.method public final forEachWhile(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNext"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-TT;>;)",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 9638
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->forEachWhile(Lio/reactivex/rxjava3/functions/Predicate;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object p1
    return-object p1
.end method

.method public final forEachWhile(Lio/reactivex/rxjava3/functions/Predicate;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "onNext",
      "onError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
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
  .line 9663
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->forEachWhile(Lio/reactivex/rxjava3/functions/Predicate;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object p1
    return-object p1
.end method

.method public final forEachWhile(Lio/reactivex/rxjava3/functions/Predicate;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "onNext",
      "onError",
      "onComplete"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-TT;>;",
      "Lio/reactivex/rxjava3/functions/Consumer<",
      "-",
      "Ljava/lang/Throwable;",
      ">;",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 9692
    const-string v0, "onNext is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9693
    const-string v0, "onError is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9694
    const-string v0, "onComplete is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9696
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/ForEachWhileObserver;
    invoke-direct { v0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/observers/ForEachWhileObserver;-><init>(Lio/reactivex/rxjava3/functions/Predicate;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V
  .line 9697
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-object v0
.end method

.method public final groupBy(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "keySelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/observables/GroupedObservable<",
      "TK;TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 9740
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    const/4 v1, 0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v2
    invoke-virtual { p0, p1, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/observables/GroupedObservable<",
      "TK;TV;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 9831
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, p2, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector",
      "delayError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/observables/GroupedObservable<",
      "TK;TV;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 9880
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector",
      "delayError",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/observables/GroupedObservable<",
      "TK;TV;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 12
  .line 9933
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9934
    const-string v0, "valueSelector is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9935
    const-string v0, "bufferSize"
    invoke-static { p4, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 9937
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableGroupBy;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move v5, p4
    move v6, p3
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableGroupBy;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final groupBy(Lio/reactivex/rxjava3/functions/Function;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "keySelector",
      "delayError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/observables/GroupedObservable<",
      "TK;TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 9785
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, v0, p2, v1 }, Lio/reactivex/rxjava3/core/Observable;->groupBy(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final groupJoin(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "other",
      "leftEnd",
      "rightEnd",
      "resultSelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<TRight:",
      "Ljava/lang/Object;",
      "T",
      "LeftEnd:Ljava/lang/Object;",
      "TRightEnd:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TTRight;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT",
      "LeftEnd;",
      ">;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TTRight;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TTRightEnd;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TTRight;>;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 12
  .line 9980
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9981
    const-string v0, "leftEnd is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9982
    const-string v0, "rightEnd is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9983
    const-string v0, "resultSelector is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 9984
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableGroupJoin;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableGroupJoin;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final hide()Lio/reactivex/rxjava3/core/Observable;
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
  .line 10008
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableHide;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableHide;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final ignoreElements()Lio/reactivex/rxjava3/core/Completable;
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 10027
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableIgnoreElementsCompletable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableIgnoreElementsCompletable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object v0
    return-object v0
.end method

.method public final isEmpty()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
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
  .registers 2
  .line 10049
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->alwaysFalse()Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->all(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final join(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "other",
      "leftEnd",
      "rightEnd",
      "resultSelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<TRight:",
      "Ljava/lang/Object;",
      "T",
      "LeftEnd:Ljava/lang/Object;",
      "TRightEnd:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TTRight;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT",
      "LeftEnd;",
      ">;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TTRight;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TTRightEnd;>;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TTRight;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 12
  .line 10092
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10093
    const-string v0, "leftEnd is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10094
    const-string v0, "rightEnd is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10095
    const-string v0, "resultSelector is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10096
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableJoin;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableJoin;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final last(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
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
  .registers 3
  .line 10140
    const-string v0, "defaultItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10141
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLastSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLastSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final lastElement()Lio/reactivex/rxjava3/core/Maybe;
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
  .line 10117
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLastMaybe;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLastMaybe;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    return-object v0
.end method

.method public final lastOrError()Lio/reactivex/rxjava3/core/Single;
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
  .registers 3
  .line 10161
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLastSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLastSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final lastOrErrorStage()Ljava/util/concurrent/CompletionStage;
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
  .line 16825
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableLastStageObserver;
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableLastStageObserver;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/CompletionStage;
    return-object v0
.end method

.method public final lastStage(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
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
  .line 16746
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableLastStageObserver;
    const/4 v1, 1
    invoke-direct { v0, v1, p1 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableLastStageObserver;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object p1
    check-cast p1, Ljava/util/concurrent/CompletionStage;
    return-object p1
.end method

.method public final lift(Lio/reactivex/rxjava3/core/ObservableOperator;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "lifter"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableOperator<",
      "+TR;-TT;>;)",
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
  .line 10311
    const-string v0, "lifter is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10312
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLift;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableLift;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableOperator;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 10336
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10337
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMap;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final mapOptional(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 16614
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16615
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableMapOptional;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableMapOptional;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final materialize()Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 10358
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMaterialize;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMaterialize;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final mergeWith(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 10457
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10458
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMergeWithCompletable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMergeWithCompletable;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/CompletableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final mergeWith(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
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
  .line 10434
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10435
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMergeWithMaybe;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMergeWithMaybe;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/MaybeSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final mergeWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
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
  .line 10383
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10384
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->merge(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final mergeWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 10408
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10409
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMergeWithSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableMergeWithSingle;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/SingleSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 10496
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final observeOn(Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "scheduler",
      "delayError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 4
  .line 10535
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final observeOn(Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "scheduler",
      "delayError",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 10576
    const-string v0, "scheduler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10577
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 10578
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableObserveOn;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableObserveOn;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;ZI)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final ofType(Ljava/lang/Class;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 10601
    const-string v0, "clazz is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10602
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->isInstanceOf(Ljava/lang/Class;)Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->cast(Ljava/lang/Class;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorComplete()Lio/reactivex/rxjava3/core/Observable;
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
  .line 10621
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->alwaysTrue()Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->onErrorComplete(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final onErrorComplete(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 10643
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10645
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableOnErrorComplete;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableOnErrorComplete;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorResumeNext(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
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
  .registers 3
  .line 10682
    const-string v0, "fallbackSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10683
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableOnErrorNext;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableOnErrorNext;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorResumeWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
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
  .line 10720
    const-string v0, "fallback is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10721
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justFunction(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->onErrorResumeNext(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorReturn(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "-",
      "Ljava/lang/Throwable;",
      "+TT;>;)",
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
  .line 10755
    const-string v0, "itemSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10756
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableOnErrorReturn;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableOnErrorReturn;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final onErrorReturnItem(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 10789
    const-string v0, "item is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10790
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justFunction(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->onErrorReturn(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final onTerminateDetach()Lio/reactivex/rxjava3/core/Observable;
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
  .line 10810
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDetach;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableDetach;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final publish(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;)",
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
  .line 10858
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10859
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservablePublishSelector;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservablePublishSelector;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final publish()Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 10831
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservablePublish;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservablePublish;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/observables/ConnectableObservable;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object v0
    return-object v0
.end method

.method public final reduce(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Maybe;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "reducer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TT;TT;TT;>;)",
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
  .line 10894
    const-string v0, "reducer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10895
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReduceMaybe;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReduceMaybe;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    return-object p1
.end method

.method public final reduce(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "seed",
      "reducer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(TR;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TR;-TT;TR;>;)",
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
  .line 10952
    const-string v0, "seed is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10953
    const-string v0, "reducer is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10954
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReduceSeedSingle;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReduceSeedSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final reduceWith(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "seedSupplier",
      "reducer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TR;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TR;-TT;TR;>;)",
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
  .line 10993
    const-string v0, "seedSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10994
    const-string v0, "reducer is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 10995
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReduceWithSingle;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReduceWithSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final repeat()Lio/reactivex/rxjava3/core/Observable;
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
  .registers 3
    const-wide v0, 9223372036854775807L
  .line 11014
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->repeat(J)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final repeat(J)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L1
    if-nez v0, :L0
  .line 11043
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 11045
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRepeat;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRepeat;-><init>(Lio/reactivex/rxjava3/core/Observable;J)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 11040
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "times >= 0 required but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final repeatUntil(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 11071
    const-string v0, "stop is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11072
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRepeatUntil;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRepeatUntil;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/BooleanSupplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final repeatWhen(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Object;",
      ">;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "*>;>;)",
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
  .line 11099
    const-string v0, "handler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11100
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRepeatWhen;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRepeatWhen;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;)",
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
  .line 11148
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11149
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-static { v0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "selector",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 11183
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11184
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    const/4 v0, 0
  .line 11185
    invoke-static { p0, p2, v0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;IZ)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;IJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "selector",
      "bufferSize",
      "time",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;IJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 13
  .line 11260
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v6
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move-wide v3, p3
    move-object v5, p5
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->replay(Lio/reactivex/rxjava3/functions/Function;IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "selector",
      "bufferSize",
      "time",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;IJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 15
  .line 11302
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11303
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 11304
    const-string v0, "unit is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11305
    const-string v0, "scheduler is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v7, 0
    move-object v1, p0
    move v2, p2
    move-wide v3, p3
    move-object v5, p5
    move-object v6, p6
  .line 11307
    invoke-static/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
  .line 11306
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "selector",
      "bufferSize",
      "time",
      "unit",
      "scheduler",
      "eagerTruncate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;IJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 15
  .line 11350
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11351
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 11352
    const-string v0, "unit is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11353
    const-string v0, "scheduler is null"
    invoke-static { p6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-object v0, p0
    move v1, p2
    move-wide v2, p3
    move-object v4, p5
    move-object v5, p6
    move v6, p7
  .line 11355
    invoke-static/range { v0 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
  .line 11354
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;IZ)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "selector",
      "bufferSize",
      "eagerTruncate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;IZ)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 11221
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11222
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 11223
    invoke-static { p0, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;IZ)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "selector",
      "time",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 11386
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v5
    move-object v0, p0
    move-object v1, p1
    move-wide v2, p2
    move-object v4, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->replay(Lio/reactivex/rxjava3/functions/Function;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "selector",
      "time",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
  .line 11420
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11421
    const-string v0, "unit is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11422
    const-string v0, "scheduler is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v6, 0
    move-object v1, p0
    move-wide v2, p2
    move-object v4, p4
    move-object v5, p5
  .line 11423
    invoke-static/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(Lio/reactivex/rxjava3/functions/Function;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "selector",
      "time",
      "unit",
      "scheduler",
      "eagerTruncate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TR;>;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
  .line 11459
    const-string v0, "selector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11460
    const-string v0, "unit is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11461
    const-string v0, "scheduler is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-object v0, p0
    move-wide v1, p2
    move-object v3, p4
    move-object v4, p5
    move v5, p6
  .line 11462
    invoke-static/range { v0 .. v5 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableInternalHelper;->replaySupplier(Lio/reactivex/rxjava3/core/Observable;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p2
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->multicastSelector(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final replay()Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 11122
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->createFrom(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object v0
    return-object v0
.end method

.method public final replay(I)Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 11493
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    const/4 v0, 0
  .line 11494
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->create(Lio/reactivex/rxjava3/core/ObservableSource;IZ)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(IJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "bufferSize",
      "time",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 11563
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v5
    move-object v0, p0
    move v1, p1
    move-wide v2, p2
    move-object v4, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->replay(IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "bufferSize",
      "time",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 11602
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 11603
    const-string v0, "unit is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11604
    const-string v0, "scheduler is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v7, 0
    move-object v1, p0
    move-wide v2, p2
    move-object v4, p4
    move-object v5, p5
    move v6, p1
  .line 11605
    invoke-static/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->create(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;IZ)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(IJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "bufferSize",
      "time",
      "unit",
      "scheduler",
      "eagerTruncate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 11646
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 11647
    const-string v0, "unit is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11648
    const-string v0, "scheduler is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-object v0, p0
    move-wide v1, p2
    move-object v3, p4
    move-object v4, p5
    move v5, p1
    move v6, p6
  .line 11649
    invoke-static/range { v0 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->create(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;IZ)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(IZ)Lio/reactivex/rxjava3/observables/ConnectableObservable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "bufferSize",
      "eagerTruncate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IZ)",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 11526
    const-string v0, "bufferSize"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 11527
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->create(Lio/reactivex/rxjava3/core/ObservableSource;IZ)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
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
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 5
  .line 11676
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->replay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/observables/ConnectableObservable;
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
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
  .line 11709
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11710
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v6, 0
    move-object v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
  .line 11711
    invoke-static/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->create(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final replay(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/observables/ConnectableObservable;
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
      "eagerTruncate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/observables/ConnectableObservable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 7
  .line 11746
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11747
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11748
    invoke-static/range { p0 .. p5 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableReplay;->create(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object p1
    return-object p1
.end method

.method public final retry()Lio/reactivex/rxjava3/core/Observable;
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
  .registers 4
    const-wide v0, 9223372036854775807L
  .line 11776
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->alwaysTrue()Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v2
    invoke-virtual { p0, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final retry(J)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 11835
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->alwaysTrue()Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L0
  .line 11859
    const-string v0, "predicate is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11861
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRetryPredicate;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRetryPredicate;-><init>(Lio/reactivex/rxjava3/core/Observable;JLio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 11857
    new-instance p3, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "times >= 0 required but it was "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p3, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p3
.end method

.method public final retry(Lio/reactivex/rxjava3/functions/BiPredicate;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 11801
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11803
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRetryBiPredicate;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRetryBiPredicate;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/BiPredicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final retry(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const-wide v0, 9223372036854775807L
  .line 11881
    invoke-virtual { p0, v0, v1, p1 }, Lio/reactivex/rxjava3/core/Observable;->retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final retryUntil(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 11900
    const-string v0, "stop is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const-wide v0, 9223372036854775807L
  .line 11901
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->predicateReverseFor(Lio/reactivex/rxjava3/functions/BooleanSupplier;)Lio/reactivex/rxjava3/functions/Predicate;
    move-result-object p1
    invoke-virtual { p0, v0, v1, p1 }, Lio/reactivex/rxjava3/core/Observable;->retry(JLio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final retryWhen(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Ljava/lang/Throwable;",
      ">;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "*>;>;)",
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
  .line 11983
    const-string v0, "handler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 11984
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRetryWhen;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableRetryWhen;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final safeSubscribe(Lio/reactivex/rxjava3/core/Observer;)V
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
      "Lio/reactivex/rxjava3/core/Observer<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 12002
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12003
    instance-of v0, p1, Lio/reactivex/rxjava3/observers/SafeObserver;
    if-eqz v0, :L0
  .line 12004
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    goto :L1
  :L0
  .line 12006
    new-instance v0, Lio/reactivex/rxjava3/observers/SafeObserver;
    invoke-direct { v0, p1 }, Lio/reactivex/rxjava3/observers/SafeObserver;-><init>(Lio/reactivex/rxjava3/core/Observer;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
  :L1
    return-void
.end method

.method public final sample(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "period",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 5
  .line 12033
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->sample(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final sample(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "period",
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
  .line 12093
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12094
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12095
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleTimed;
    const/4 v7, 0
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final sample(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "period",
      "unit",
      "scheduler",
      "emitLast"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 12130
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12131
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12132
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleTimed;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final sample(JLjava/util/concurrent/TimeUnit;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "period",
      "unit",
      "emitLast"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 12065
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->sample(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final sample(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sampler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 12157
    const-string v0, "sampler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12158
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleWithObservable;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleWithObservable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final sample(Lio/reactivex/rxjava3/core/ObservableSource;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sampler",
      "emitLast"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 12190
    const-string v0, "sampler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12191
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleWithObservable;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSampleWithObservable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final scan(Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "accumulator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TT;TT;TT;>;)",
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
  .line 12220
    const-string v0, "accumulator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12221
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScan;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScan;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final scan(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "initialValue",
      "accumulator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(TR;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TR;-TT;TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 12270
    const-string v0, "initialValue is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12271
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->justSupplier(Ljava/lang/Object;)Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object p1
    invoke-virtual { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->scanWith(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final scanWith(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "seedSupplier",
      "accumulator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TR;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "TR;-TT;TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 12306
    const-string v0, "seedSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12307
    const-string v0, "accumulator is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12308
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScanSeed;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScanSeed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final serialize()Lio/reactivex/rxjava3/core/Observable;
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
  .line 12334
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSerialized;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSerialized;-><init>(Lio/reactivex/rxjava3/core/Observable;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final share()Lio/reactivex/rxjava3/core/Observable;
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
  .line 12357
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Observable;->publish()Lio/reactivex/rxjava3/observables/ConnectableObservable;
    move-result-object v0
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/observables/ConnectableObservable;->refCount()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final single(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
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
  .registers 3
  .line 12402
    const-string v0, "defaultItem is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12403
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final singleElement()Lio/reactivex/rxjava3/core/Maybe;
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
  .line 12378
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleMaybe;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleMaybe;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Maybe;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object v0
    return-object v0
.end method

.method public final singleOrError()Lio/reactivex/rxjava3/core/Single;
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
  .registers 3
  .line 12425
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSingleSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Object;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final singleOrErrorStage()Ljava/util/concurrent/CompletionStage;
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
  .line 16799
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableSingleStageObserver;
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableSingleStageObserver;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/CompletionStage;
    return-object v0
.end method

.method public final singleStage(Ljava/lang/Object;)Ljava/util/concurrent/CompletionStage;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultItem"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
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
  .line 16712
    new-instance v0, Lio/reactivex/rxjava3/internal/jdk8/ObservableSingleStageObserver;
    const/4 v1, 1
    invoke-direct { v0, v1, p1 }, Lio/reactivex/rxjava3/internal/jdk8/ObservableSingleStageObserver;-><init>(ZLjava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object p1
    check-cast p1, Ljava/util/concurrent/CompletionStage;
    return-object p1
.end method

.method public final skip(J)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L1
    if-nez v0, :L0
  .line 12452
    invoke-static { p0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 12454
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkip;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkip;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;J)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 12449
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "count >= 0 expected but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final skip(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 4
  .line 12480
    invoke-static { p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->skipUntil(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skip(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 12507
    invoke-static { p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->skipUntil(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipLast(I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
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
    if-ltz p1, :L1
    if-nez p1, :L0
  .line 12539
    invoke-static { p0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 12541
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipLast;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipLast;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 12536
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "count >= 0 required but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final skipLast(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:trampoline"
  .end annotation
  .registers 11
  .line 12569
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->trampoline()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v5, 0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
    const/4 v5, 0
  .line 12629
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
  .line 12661
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    move v5, p5
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "time",
      "unit",
      "scheduler",
      "delayError",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 16
  .line 12696
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12697
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12698
    const-string v0, "bufferSize"
    invoke-static { p6, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    shl-int/lit8 v7, p6, 1
  .line 12701
    new-instance p6, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipLastTimed;
    move-object v1, p6
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move v8, p5
    invoke-direct/range { v1 .. v8 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipLastTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;IZ)V
    invoke-static { p6 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipLast(JLjava/util/concurrent/TimeUnit;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:trampoline"
  .end annotation
  .registers 12
  .line 12600
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->trampoline()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->skipLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipUntil(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;)",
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
  .line 12726
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12727
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipUntil;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipUntil;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final skipWhile(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 12750
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12751
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipWhile;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSkipWhile;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final sorted()Lio/reactivex/rxjava3/core/Observable;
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
  .registers 3
  .line 12778
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Observable;->toList()Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Single;->toObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->naturalComparator()Ljava/util/Comparator;
    move-result-object v1
    invoke-static { v1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->listSorter(Ljava/util/Comparator;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->flatMapIterable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final sorted(Ljava/util/Comparator;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "comparator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Comparator<",
      "-TT;>;)",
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
  .line 12803
    const-string v0, "comparator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12804
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Observable;->toList()Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Single;->toObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->listSorter(Ljava/util/Comparator;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->flatMapIterable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 12851
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12852
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Completable;->wrap(Lio/reactivex/rxjava3/core/CompletableSource;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Completable;->toObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-static { p1, p0 }, Lio/reactivex/rxjava3/core/Observable;->concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 12895
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12896
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Maybe;->wrap(Lio/reactivex/rxjava3/core/MaybeSource;)Lio/reactivex/rxjava3/core/Maybe;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-static { p1, p0 }, Lio/reactivex/rxjava3/core/Observable;->concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 12919
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v0, 2
  .line 12920
    new-array v0, v0, [Lio/reactivex/rxjava3/core/ObservableSource;
    const/4 v1, 0
    aput-object p1, v0, v1
    const/4 p1, 1
    aput-object p0, v0, p1
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final startWith(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 12873
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 12874
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Single;->wrap(Lio/reactivex/rxjava3/core/SingleSource;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/Single;->toObservable()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-static { p1, p0 }, Lio/reactivex/rxjava3/core/Observable;->concat(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final varargs startWithArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "items"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)",
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .registers 4
  .line 12972
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Observable;->fromArray([Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 12973
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    if-ne p1, v0, :L0
  .line 12974
    invoke-static { p0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
    const/4 v0, 2
  .line 12976
    new-array v0, v0, [Lio/reactivex/rxjava3/core/ObservableSource;
    const/4 v1, 0
    aput-object p1, v0, v1
    const/4 p1, 1
    aput-object p0, v0, p1
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final startWithItem(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 2
  .line 12946
    new-array v0, v0, [Lio/reactivex/rxjava3/core/ObservableSource;
    const/4 v1, 0
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    aput-object p1, v0, v1
    const/4 p1, 1
    aput-object p0, v0, p1
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final startWithIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "items"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
    const/4 v0, 2
  .line 12830
    new-array v0, v0, [Lio/reactivex/rxjava3/core/ObservableSource;
    const/4 v1, 0
    invoke-static { p1 }, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    aput-object p1, v0, v1
    const/4 p1, 1
    aput-object p0, v0, p1
    invoke-static { v0 }, Lio/reactivex/rxjava3/core/Observable;->concatArray([Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final subscribe()Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 12996
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v0
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;
    sget-object v2, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object v0
    return-object v0
.end method

.method public final subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onNext"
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
  .registers 4
  .line 13021
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;
    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, p1, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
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
      "onNext",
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
  .line 13046
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_ACTION:Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object p1
    return-object p1
.end method

.method public final subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "onNext",
      "onError",
      "onComplete"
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
      ">;",
      "Lio/reactivex/rxjava3/functions/Action;",
      ")",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 13075
    const-string v0, "onNext is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13076
    const-string v0, "onError is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13077
    const-string v0, "onComplete is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13079
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/LambdaObserver;
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;
    move-result-object v1
    invoke-direct { v0, p1, p2, p3, v1 }, Lio/reactivex/rxjava3/internal/observers/LambdaObserver;-><init>(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Consumer;)V
  .line 13081
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-object v0
.end method

.method public final subscribe(Lio/reactivex/rxjava3/core/Observer;)V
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
      "Lio/reactivex/rxjava3/core/Observer<",
      "-TT;>;)V"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .catch Ljava/lang/NullPointerException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 13089
    const-string v0, "observer is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  :L0
  .line 13091
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onSubscribe(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object p1
  .line 13093
    const-string v0, "The RxJavaPlugins.onSubscribe hook returned a null Observer. Please change the handler provided to RxJavaPlugins.setOnObservableSubscribe for invalid null returns. Further reading: https://github.com/ReactiveX/RxJava/wiki/Plugins"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13095
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeActual(Lio/reactivex/rxjava3/core/Observer;)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 13099
    invoke-static { p1 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->throwIfFatal(Ljava/lang/Throwable;)V
  .line 13102
    invoke-static { p1 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onError(Ljava/lang/Throwable;)V
  .line 13104
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Actually not, but can't throw other exceptions due to RS"
    invoke-direct { v0, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
  .line 13105
    invoke-virtual { v0, p1 }, Ljava/lang/NullPointerException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 13106
    throw v0
  :L3
    move-exception p1
  .line 13097
    throw p1
.end method

.method protected abstract subscribeActual(Lio/reactivex/rxjava3/core/Observer;)V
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
      "Lio/reactivex/rxjava3/core/Observer<",
      "-TT;>;)V"
    }
  .end annotation
.end method

.method public final subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 13173
    const-string v0, "scheduler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13174
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSubscribeOn;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSubscribeOn;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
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
      "Lio/reactivex/rxjava3/core/Observer<",
      "-TT;>;>(TE;)TE;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 13148
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-object p1
.end method

.method public final switchIfEmpty(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "+TT;>;)",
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
  .line 13197
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13198
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchIfEmpty;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchIfEmpty;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 13228
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->switchMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMap(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "bufferSize"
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
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 13261
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13262
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 13263
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    if-eqz v0, :L1
  .line 13265
    move-object p2, p0
    check-cast p2, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    invoke-interface { p2 }, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;->get()Ljava/lang/Object;
    move-result-object p2
    if-nez p2, :L0
  .line 13267
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 13269
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScalarXMap;->scalarXMap(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 13271
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapCompletable(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;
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
  .registers 4
  .line 13313
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13314
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapCompletable;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapCompletable;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapCompletableDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Completable;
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
  .registers 4
  .line 13357
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13358
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapCompletable;
    const/4 v1, 1
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapCompletable;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Completable;)Lio/reactivex/rxjava3/core/Completable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 13521
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->switchMapDelayError(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapDelayError(Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mapper",
      "bufferSize"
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
      "+TR;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 13556
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13557
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 13558
    instance-of v0, p0, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    if-eqz v0, :L1
  .line 13560
    move-object p2, p0
    check-cast p2, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;
    invoke-interface { p2 }, Lio/reactivex/rxjava3/internal/fuseable/ScalarSupplier;->get()Ljava/lang/Object;
    move-result-object p2
    if-nez p2, :L0
  .line 13562
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 13564
    invoke-static { p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableScalarXMap;->scalarXMap(Ljava/lang/Object;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 13566
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;
    const/4 v1, 1
    invoke-direct { v0, p0, p1, p2, v1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableSwitchMap;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;IZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapMaybe(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 13395
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13396
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapMaybe;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapMaybe;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapMaybeDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 13423
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13424
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapMaybe;
    const/4 v1, 1
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapMaybe;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapSingle(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 13455
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13456
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapSingle;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapSingle;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final switchMapSingleDelayError(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 13488
    const-string v0, "mapper is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13489
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapSingle;
    const/4 v1, 1
    invoke-direct { v0, p0, p1, v1 }, Lio/reactivex/rxjava3/internal/operators/mixed/ObservableSwitchMapSingle;-><init>(Lio/reactivex/rxjava3/core/Observable;Lio/reactivex/rxjava3/functions/Function;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final take(J)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L0
  .line 13600
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTake;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTake;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;J)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
  .line 13598
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "count >= 0 required but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final take(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 13628
    invoke-static { p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->takeUntil(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final take(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 13658
    invoke-static { p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->takeUntil(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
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
    if-ltz p1, :L2
    if-nez p1, :L0
  .line 13687
    new-instance p1, Lio/reactivex/rxjava3/internal/operators/observable/ObservableIgnoreElements;
    invoke-direct { p1, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableIgnoreElements;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { p1 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L0
    const/4 v0, 1
    if-ne p1, v0, :L1
  .line 13690
    new-instance p1, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeLastOne;
    invoke-direct { p1, p0 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeLastOne;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { p1 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L1
  .line 13692
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeLast;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeLast;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
  :L2
  .line 13684
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "count >= 0 required but it was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final takeLast(JJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "count",
      "time",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:trampoline"
  .end annotation
  .registers 15
  .line 13721
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->trampoline()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v6
    const/4 v7, 0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v8
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    move-object v5, p5
    invoke-virtual/range { v0 .. v8 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "count",
      "time",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 16
    const/4 v7, 0
  .line 13753
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v8
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    move-object v5, p5
    move-object v6, p6
    invoke-virtual/range { v0 .. v8 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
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
      "count",
      "time",
      "unit",
      "scheduler",
      "delayError",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 20
    move-wide v2, p1
  .line 13790
    const-string v0, "unit is null"
    move-object/from16 v6, p5
    invoke-static { v6, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13791
    const-string v0, "scheduler is null"
    move-object/from16 v7, p6
    invoke-static { v7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13792
    const-string v0, "bufferSize"
    move/from16 v8, p8
    invoke-static { v8, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
    const-wide/16 v0, 0
    cmp-long v0, v2, v0
    if-ltz v0, :L0
  .line 13796
    new-instance v10, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeLastTimed;
    move-object v0, v10
    move-object v1, p0
    move-wide v2, p1
    move-wide v4, p3
    move-object/from16 v6, p5
    move-object/from16 v7, p6
    move/from16 v8, p8
    move/from16 v9, p7
    invoke-direct/range { v0 .. v9 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeLastTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;IZ)V
    invoke-static { v10 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
  :L0
  .line 13794
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v4, "count >= 0 required but it was "
    invoke-direct { v1, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final takeLast(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:trampoline"
  .end annotation
  .registers 11
  .line 13822
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->trampoline()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v5, 0
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
    const/4 v5, 0
  .line 13880
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
  .line 13911
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    move v5, p5
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "time",
      "unit",
      "scheduler",
      "delayError",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 16
    const-wide v1, 9223372036854775807L
    move-object v0, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move v7, p5
    move v8, p6
  .line 13945
    invoke-virtual/range { v0 .. v8 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeLast(JLjava/util/concurrent/TimeUnit;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:trampoline"
  .end annotation
  .registers 12
  .line 13852
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->trampoline()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v6
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->takeLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeUntil(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "<U:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;)",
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
  .line 13971
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 13972
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeUntil;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeUntil;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeUntil(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "stopPredicate"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Predicate<",
      "-TT;>;)",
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
  .line 14001
    const-string v0, "stopPredicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14002
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeUntilPredicate;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeUntilPredicate;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final takeWhile(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 14026
    const-string v0, "predicate is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14027
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeWhile;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTakeWhile;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Predicate;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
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
  .line 16449
    new-instance v0, Lio/reactivex/rxjava3/observers/TestObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/observers/TestObserver;-><init>()V
  .line 16450
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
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
  .line 16471
    new-instance v0, Lio/reactivex/rxjava3/observers/TestObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/observers/TestObserver;-><init>()V
    if-eqz p1, :L0
  .line 16473
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/observers/TestObserver;->dispose()V
  :L0
  .line 16475
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-object v0
.end method

.method public final throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "windowDuration",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 5
  .line 14055
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleFirst(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "skipDuration",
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
  .line 14086
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14087
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14088
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableThrottleFirstTimed;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableThrottleFirstTimed;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleLast(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "intervalDuration",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 4
  .line 14118
    invoke-virtual { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->sample(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleLast(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "intervalDuration",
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 14151
    invoke-virtual { p0, p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->sample(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 10
  .line 14184
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->throttleLatest(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleLatest(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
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
  .line 14251
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->throttleLatest(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleLatest(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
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
      "emitLast"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 14
  .line 14285
    const-string v0, "unit is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14286
    const-string v0, "scheduler is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14287
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableThrottleLatest;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-object v5, p3
    move-object v6, p4
    move v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableThrottleLatest;-><init>(Lio/reactivex/rxjava3/core/Observable;JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleLatest(JLjava/util/concurrent/TimeUnit;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timeout",
      "unit",
      "emitLast"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 11
  .line 14217
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move v5, p4
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->throttleLatest(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleWithTimeout(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 4
  .line 14319
    invoke-virtual { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->debounce(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final throttleWithTimeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 5
  .line 14354
    invoke-virtual { p0, p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->debounce(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeInterval()Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14375
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final timeInterval(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14399
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeInterval(Ljava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14422
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeInterval(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 14447
    const-string v0, "unit is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14448
    const-string v0, "scheduler is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14449
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimeInterval;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableTimeInterval;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 10
    const/4 v4, 0
  .line 14539
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v5
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 12
  .line 14568
    const-string v0, "fallback is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14569
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v6
    move-object v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v1 .. v6 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 11
    const/4 v4, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v5, p4
  .line 14630
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 12
  .line 14600
    const-string v0, "fallback is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p5
    move-object v5, p4
  .line 14601
    invoke-direct/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "firstTimeoutIndicator",
      "itemTimeoutIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 14664
    const-string v0, "firstTimeoutIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v0, 0
  .line 14665
    invoke-direct { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "firstTimeoutIndicator",
      "itemTimeoutIndicator",
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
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
  .line 14704
    const-string v0, "firstTimeoutIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14705
    const-string v0, "fallback is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14706
    invoke-direct { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "itemTimeoutIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;)",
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
    const/4 v0, 0
  .line 14479
    invoke-direct { p0, v0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timeout(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "itemTimeoutIndicator",
      "fallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TT;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 14512
    const-string v0, "fallback is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v0, 0
  .line 14513
    invoke-direct { p0, v0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->timeout0(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timestamp()Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14745
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { p0, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final timestamp(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14769
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timestamp(Ljava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14792
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final timestamp(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/schedulers/Timed<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 14817
    const-string v0, "unit is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14818
    const-string v0, "scheduler is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14819
    invoke-static { p1, p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->timestampWith(Ljava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final to(Lio/reactivex/rxjava3/core/ObservableConverter;)Ljava/lang/Object;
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
      "Lio/reactivex/rxjava3/core/ObservableConverter<",
      "TT;+TR;>;)TR;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14841
    const-string v0, "converter is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lio/reactivex/rxjava3/core/ObservableConverter;
    invoke-interface { p1, p0 }, Lio/reactivex/rxjava3/core/ObservableConverter;->apply(Lio/reactivex/rxjava3/core/Observable;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final toFlowable(Lio/reactivex/rxjava3/core/BackpressureStrategy;)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "strategy"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/BackpressureStrategy;",
      ")",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/BackpressureSupport;
    value = .enum Lio/reactivex/rxjava3/annotations/BackpressureKind;->SPECIAL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 15241
    const-string v0, "strategy is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15242
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableFromObservable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableFromObservable;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;)V
  .line 15243
    sget-object v1, Lio/reactivex/rxjava3/core/Observable$1;->$SwitchMap$io$reactivex$rxjava3$core$BackpressureStrategy:[I
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/core/BackpressureStrategy;->ordinal()I
    move-result p1
    aget p1, v1, p1
    const/4 v1, 1
    if-eq p1, v1, :L3
    const/4 v1, 2
    if-eq p1, v1, :L2
    const/4 v1, 3
    if-eq p1, v1, :L1
    const/4 v1, 4
    if-eq p1, v1, :L0
  .line 15253
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Flowable;->onBackpressureBuffer()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
  :L0
  .line 15251
    new-instance p1, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableOnBackpressureError;
    invoke-direct { p1, v0 }, Lio/reactivex/rxjava3/internal/operators/flowable/FlowableOnBackpressureError;-><init>(Lio/reactivex/rxjava3/core/Flowable;)V
    invoke-static { p1 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Flowable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
  :L1
    return-object v0
  :L2
  .line 15247
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Flowable;->onBackpressureLatest()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
  :L3
  .line 15245
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Flowable;->onBackpressureDrop()Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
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
  .line 5804
    new-instance v0, Lio/reactivex/rxjava3/internal/observers/FutureObserver;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/observers/FutureObserver;-><init>()V
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeWith(Lio/reactivex/rxjava3/core/Observer;)Lio/reactivex/rxjava3/core/Observer;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/Future;
    return-object v0
.end method

.method public final toList()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
    const/16 v0, 16
  .line 14871
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->toList(I)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final toList(I)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14904
    const-string v0, "capacityHint"
    invoke-static { p1, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 14905
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableToListSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableToListSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toList(Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "collectionSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U::",
      "Ljava/util/Collection<",
      "-TT;>;>(",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "TU;>;)",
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
  .line 14939
    const-string v0, "collectionSupplier is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14940
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableToListSingle;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableToListSingle;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Supplier;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Single;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "keySelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 14971
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 14972
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/HashMapSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toMapKeySelector(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/functions/BiConsumer;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->collect(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;TV;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 15008
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15009
    const-string v0, "valueSelector is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15010
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/HashMapSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
    invoke-static { p1, p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toMapKeyValueSelector(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/functions/BiConsumer;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->collect(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector",
      "mapSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
      "Ljava/util/Map<",
      "TK;TV;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;TV;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 15046
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15047
    const-string v0, "valueSelector is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15048
    const-string v0, "mapSupplier is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15049
    invoke-static { p1, p2 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toMapKeyValueSelector(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/functions/BiConsumer;
    move-result-object p1
    invoke-virtual { p0, p3, p1 }, Lio/reactivex/rxjava3/core/Observable;->collect(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMultimap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "keySelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;",
      "Ljava/util/Collection<",
      "TT;>;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 15077
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->identity()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
  .line 15078
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/HashMapSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v1
  .line 15079
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asFunction()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v2
  .line 15080
    invoke-virtual { p0, p1, v0, v1, v2 }, Lio/reactivex/rxjava3/core/Observable;->toMultimap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMultimap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;",
      "Ljava/util/Collection<",
      "TV;>;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 15112
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/HashMapSupplier;->asSupplier()Lio/reactivex/rxjava3/functions/Supplier;
    move-result-object v0
  .line 15113
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asFunction()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v1
  .line 15114
    invoke-virtual { p0, p1, p2, v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->toMultimap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMultimap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector",
      "mapSupplier"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "Ljava/util/Map<",
      "TK;",
      "Ljava/util/Collection<",
      "TV;>;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;",
      "Ljava/util/Collection<",
      "TV;>;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 15196
    invoke-static { }, Lio/reactivex/rxjava3/internal/util/ArrayListSupplier;->asFunction()Lio/reactivex/rxjava3/functions/Function;
    move-result-object v0
    invoke-virtual { p0, p1, p2, p3, v0 }, Lio/reactivex/rxjava3/core/Observable;->toMultimap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toMultimap(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "keySelector",
      "valueSelector",
      "mapSupplier",
      "collectionFactory"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TK;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TT;+TV;>;",
      "Lio/reactivex/rxjava3/functions/Supplier<",
      "+",
      "Ljava/util/Map<",
      "TK;",
      "Ljava/util/Collection<",
      "TV;>;>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TK;+",
      "Ljava/util/Collection<",
      "-TV;>;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/Map<",
      "TK;",
      "Ljava/util/Collection<",
      "TV;>;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 15154
    const-string v0, "keySelector is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15155
    const-string v0, "valueSelector is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15156
    const-string v0, "mapSupplier is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15157
    const-string v0, "collectionFactory is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15158
    invoke-static { p1, p2, p4 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toMultimapKeyValueSelector(Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/functions/BiConsumer;
    move-result-object p1
    invoke-virtual { p0, p3, p1 }, Lio/reactivex/rxjava3/core/Observable;->collect(Lio/reactivex/rxjava3/functions/Supplier;Lio/reactivex/rxjava3/functions/BiConsumer;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toSortedList()Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 2
  .line 15285
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->naturalComparator()Ljava/util/Comparator;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/core/Observable;->toSortedList(Ljava/util/Comparator;)Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    return-object v0
.end method

.method public final toSortedList(I)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 15381
    invoke-static { }, Lio/reactivex/rxjava3/internal/functions/Functions;->naturalComparator()Ljava/util/Comparator;
    move-result-object v0
    invoke-virtual { p0, v0, p1 }, Lio/reactivex/rxjava3/core/Observable;->toSortedList(Ljava/util/Comparator;I)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toSortedList(Ljava/util/Comparator;)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "comparator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Comparator<",
      "-TT;>;)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 15313
    const-string v0, "comparator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15314
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Observable;->toList()Lio/reactivex/rxjava3/core/Single;
    move-result-object v0
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->listSorter(Ljava/util/Comparator;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/core/Single;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final toSortedList(Ljava/util/Comparator;I)Lio/reactivex/rxjava3/core/Single;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "comparator",
      "capacityHint"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Comparator<",
      "-TT;>;I)",
      "Lio/reactivex/rxjava3/core/Single<",
      "Ljava/util/List<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 15346
    const-string v0, "comparator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15347
    invoke-virtual { p0, p2 }, Lio/reactivex/rxjava3/core/Observable;->toList(I)Lio/reactivex/rxjava3/core/Single;
    move-result-object p2
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/functions/Functions;->listSorter(Ljava/util/Comparator;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lio/reactivex/rxjava3/core/Single;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Single;
    move-result-object p1
    return-object p1
.end method

.method public final unsubscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 3
  .line 15404
    const-string v0, "scheduler is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15405
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableUnsubscribeOn;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableUnsubscribeOn;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/Scheduler;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(J)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 9
  .line 15430
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p1
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->window(JJI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JJ)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "count",
      "skip"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 11
  .line 15458
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v5
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    invoke-virtual/range { v0 .. v5 }, Lio/reactivex/rxjava3/core/Observable;->window(JJI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JJI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "count",
      "skip",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 14
  .line 15488
    const-string v0, "count"
    invoke-static { p1, p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(JLjava/lang/String;)J
  .line 15489
    const-string v0, "skip"
    invoke-static { p3, p4, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(JLjava/lang/String;)J
  .line 15490
    const-string v0, "bufferSize"
    invoke-static { p5, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 15491
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindow;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move v7, p5
    invoke-direct/range { v1 .. v7 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindow;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;JJI)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JJLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timespan",
      "timeskip",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 14
  .line 15527
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v6
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v7
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    move-object v5, p5
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "timeskip",
      "unit",
      "scheduler"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 15
  .line 15565
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v7
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
    move-object v5, p5
    move-object v6, p6
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "timeskip",
      "unit",
      "scheduler",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 21
  .line 15605
    const-string v0, "timespan"
    move-wide v3, p1
    invoke-static { p1, p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(JLjava/lang/String;)J
  .line 15606
    const-string v0, "timeskip"
    move-wide/from16 v5, p3
    invoke-static { v5, v6, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(JLjava/lang/String;)J
  .line 15607
    const-string v0, "bufferSize"
    move/from16 v11, p7
    invoke-static { v11, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 15608
    const-string v0, "scheduler is null"
    move-object/from16 v8, p6
    invoke-static { v8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15609
    const-string v0, "unit is null"
    move-object/from16 v7, p5
    invoke-static { v7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15610
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowTimed;
    const-wide v9, 9223372036854775807L
    const/4 v12, 0
    move-object v1, v0
    move-object v2, p0
    invoke-direct/range { v1 .. v12 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowTimed;-><init>(Lio/reactivex/rxjava3/core/Observable;JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JIZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "timespan",
      "unit"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 12
  .line 15643
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const-wide v5, 9223372036854775807L
    const/4 v7, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZ)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;J)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timespan",
      "unit",
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "J)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 14
  .line 15681
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    const/4 v7, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-wide v5, p4
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZ)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;JZ)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "unit",
      "count",
      "restart"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "JZ)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "io.reactivex:computation"
  .end annotation
  .registers 15
  .line 15721
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->computation()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v4
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-wide v5, p4
    move v7, p6
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZ)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "timespan",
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
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 13
    const-wide v5, 9223372036854775807L
    const/4 v7, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
  .line 15757
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZ)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;J)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "unit",
      "scheduler",
      "count"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "J)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 15
    const/4 v7, 0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    move-wide v5, p5
  .line 15797
    invoke-virtual/range { v0 .. v7 }, Lio/reactivex/rxjava3/core/Observable;->window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZ)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZ)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "timespan",
      "unit",
      "scheduler",
      "count",
      "restart"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "JZ)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 17
  .line 15839
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v8
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p4
    move-wide v5, p5
    move/from16 v7, p7
    invoke-virtual/range { v0 .. v8 }, Lio/reactivex/rxjava3/core/Observable;->window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final window(JLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JZI)Lio/reactivex/rxjava3/core/Observable;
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
      "timespan",
      "unit",
      "scheduler",
      "count",
      "restart",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "JZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "custom"
  .end annotation
  .registers 22
  .line 15884
    const-string v0, "bufferSize"
    move/from16 v11, p8
    invoke-static { v11, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 15885
    const-string v0, "scheduler is null"
    move-object/from16 v8, p4
    invoke-static { v8, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15886
    const-string v0, "unit is null"
    move-object/from16 v7, p3
    invoke-static { v7, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15887
    const-string v0, "count"
    move-wide/from16 v9, p5
    invoke-static { v9, v10, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(JLjava/lang/String;)J
  .line 15888
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowTimed;
    move-object v1, v0
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p1
    move/from16 v12, p7
    invoke-direct/range { v1 .. v12 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowTimed;-><init>(Lio/reactivex/rxjava3/core/Observable;JJLjava/util/concurrent/TimeUnit;Lio/reactivex/rxjava3/core/Scheduler;JIZ)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
    return-object v0
.end method

.method public final window(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "boundaryIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<B:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TB;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 3
  .line 15919
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->window(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(Lio/reactivex/rxjava3/core/ObservableSource;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "boundaryIndicator",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<B:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TB;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 15953
    const-string v0, "boundaryIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 15954
    const-string v0, "bufferSize"
    invoke-static { p2, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 15955
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowBoundary;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowBoundary;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "openingIndicator",
      "closingIndicator"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TU;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 15992
    invoke-static { }, Lio/reactivex/rxjava3/core/Observable;->bufferSize()I
    move-result v0
    invoke-virtual { p0, p1, p2, v0 }, Lio/reactivex/rxjava3/core/Observable;->window(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final window(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "openingIndicator",
      "closingIndicator",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-TU;+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TV;>;>;I)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TT;>;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 16032
    const-string v0, "openingIndicator is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16033
    const-string v0, "closingIndicator is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16034
    const-string v0, "bufferSize"
    invoke-static { p3, v0 }, Lio/reactivex/rxjava3/internal/functions/ObjectHelper;->verifyPositive(ILjava/lang/String;)I
  .line 16035
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowBoundarySelector;
    invoke-direct { v0, p0, p1, p2, p3 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWindowBoundarySelector;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;I)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final withLatestFrom(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT3;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT4;>;",
      "Lio/reactivex/rxjava3/functions/Function5<",
      "-TT;-TT1;-TT2;-TT3;-TT4;TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 7
  .line 16188
    const-string v0, "source1 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16189
    const-string v0, "source2 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16190
    const-string v0, "source3 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16191
    const-string v0, "source4 is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16192
    const-string v0, "combiner is null"
    invoke-static { p5, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16193
    invoke-static { p5 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function5;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p5
  .line 16194
    filled-new-array { p1, p2, p3, p4 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p1
    invoke-virtual { p0, p1, p5 }, Lio/reactivex/rxjava3/core/Observable;->withLatestFrom([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final withLatestFrom(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/core/Observable;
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
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT2;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT3;>;",
      "Lio/reactivex/rxjava3/functions/Function4<",
      "-TT;-TT1;-TT2;-TT3;TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 6
  .line 16143
    const-string v0, "source1 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16144
    const-string v0, "source2 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16145
    const-string v0, "source3 is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16146
    const-string v0, "combiner is null"
    invoke-static { p4, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16147
    invoke-static { p4 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function4;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p4
  .line 16148
    filled-new-array { p1, p2, p3 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p1
    invoke-virtual { p0, p1, p4 }, Lio/reactivex/rxjava3/core/Observable;->withLatestFrom([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final withLatestFrom(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "source1",
      "source2",
      "combiner"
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT1;>;",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "TT2;>;",
      "Lio/reactivex/rxjava3/functions/Function3<",
      "-TT;-TT1;-TT2;TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 16102
    const-string v0, "source1 is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16103
    const-string v0, "source2 is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16104
    const-string v0, "combiner is null"
    invoke-static { p3, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16105
    invoke-static { p3 }, Lio/reactivex/rxjava3/internal/functions/Functions;->toFunction(Lio/reactivex/rxjava3/functions/Function3;)Lio/reactivex/rxjava3/functions/Function;
    move-result-object p3
  .line 16106
    filled-new-array { p1, p2 }, [Lio/reactivex/rxjava3/core/ObservableSource;
    move-result-object p1
    invoke-virtual { p0, p1, p3 }, Lio/reactivex/rxjava3/core/Observable;->withLatestFrom([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final withLatestFrom(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "other",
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16065
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16066
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16068
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWithLatestFrom;
    invoke-direct { v0, p0, p2, p1 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWithLatestFrom;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;Lio/reactivex/rxjava3/core/ObservableSource;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final withLatestFrom(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "others",
      "combiner"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "*>;>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16254
    const-string v0, "others is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16255
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16256
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWithLatestFromMany;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWithLatestFromMany;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final withLatestFrom([Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "others",
      "combiner"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">([",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "*>;",
      "Lio/reactivex/rxjava3/functions/Function<",
      "-[",
      "Ljava/lang/Object;",
      "TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16223
    const-string v0, "others is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16224
    const-string v0, "combiner is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16225
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWithLatestFromMany;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableWithLatestFromMany;-><init>(Lio/reactivex/rxjava3/core/ObservableSource;[Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/Function;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final zipWith(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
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
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16334
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16335
    invoke-static { p0, p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final zipWith(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;Z)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "other",
      "zipper",
      "delayError"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;Z)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16381
    invoke-static { p0, p1, p2, p3 }, Lio/reactivex/rxjava3/core/Observable;->zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;Z)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final zipWith(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;ZI)Lio/reactivex/rxjava3/core/Observable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "other",
      "zipper",
      "delayError",
      "bufferSize"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<U:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/core/ObservableSource<",
      "+TU;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;ZI)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 5
  .line 16430
    invoke-static { p0, p1, p2, p3, p4 }, Lio/reactivex/rxjava3/core/Observable;->zip(Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/core/ObservableSource;Lio/reactivex/rxjava3/functions/BiFunction;ZI)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method

.method public final zipWith(Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/BiFunction;)Lio/reactivex/rxjava3/core/Observable;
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
      "Ljava/lang/Iterable<",
      "TU;>;",
      "Lio/reactivex/rxjava3/functions/BiFunction<",
      "-TT;-TU;+TR;>;)",
      "Lio/reactivex/rxjava3/core/Observable<",
      "TR;>;"
    }
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/CheckReturnValue;
  .end annotation
  .annotation runtime Lio/reactivex/rxjava3/annotations/SchedulerSupport;
    value = "none"
  .end annotation
  .registers 4
  .line 16289
    const-string v0, "other is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16290
    const-string/jumbo v0, "zipper is null"
    invoke-static { p2, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 16291
    new-instance v0, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZipIterable;
    invoke-direct { v0, p0, p1, p2 }, Lio/reactivex/rxjava3/internal/operators/observable/ObservableZipIterable;-><init>(Lio/reactivex/rxjava3/core/Observable;Ljava/lang/Iterable;Lio/reactivex/rxjava3/functions/BiFunction;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/plugins/RxJavaPlugins;->onAssembly(Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
    return-object p1
.end method
