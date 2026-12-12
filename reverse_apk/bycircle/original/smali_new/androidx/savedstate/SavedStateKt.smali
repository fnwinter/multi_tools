.class public final Landroidx/savedstate/SavedStateKt;
.super Ljava/lang/Object;

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "androidx/savedstate/SavedStateKt__SavedStateKt",
    "androidx/savedstate/SavedStateKt__SavedState_androidKt"
  }
  k = 4
  mv = {
    2,
    0,
    0
  }
  xi = 48
.end annotation

.method public final static read(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Landroid/os/Bundle;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroidx/savedstate/SavedStateReader;",
      "+TT;>;)TT;"
    }
  .end annotation
  .registers 2
  .line 1
    invoke-static { p0, p1 }, Landroidx/savedstate/SavedStateKt__SavedStateKt;->read(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    move-result-object p0
    return-object p0
.end method

.method public final static savedState(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;)Landroid/os/Bundle;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/Bundle;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroidx/savedstate/SavedStateWriter;",
      "Lkotlin/Unit;",
      ">;)",
      "Landroid/os/Bundle;"
    }
  .end annotation
  .registers 2
  .line 1
    invoke-static { p0, p1 }, Landroidx/savedstate/SavedStateKt__SavedState_androidKt;->savedState(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;)Landroid/os/Bundle;
    move-result-object p0
    return-object p0
.end method

.method public final static savedState(Ljava/util/Map;Lkotlin/jvm/functions/Function1;)Landroid/os/Bundle;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "+",
      "Ljava/lang/Object;",
      ">;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroidx/savedstate/SavedStateWriter;",
      "Lkotlin/Unit;",
      ">;)",
      "Landroid/os/Bundle;"
    }
  .end annotation
  .registers 2
  .line 1
    invoke-static { p0, p1 }, Landroidx/savedstate/SavedStateKt__SavedState_androidKt;->savedState(Ljava/util/Map;Lkotlin/jvm/functions/Function1;)Landroid/os/Bundle;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic savedState$default(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/os/Bundle;
  .registers 4
  .line 1
    invoke-static { p0, p1, p2, p3 }, Landroidx/savedstate/SavedStateKt__SavedState_androidKt;->savedState$default(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/os/Bundle;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic savedState$default(Ljava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/os/Bundle;
  .registers 4
  .line 1
    invoke-static { p0, p1, p2, p3 }, Landroidx/savedstate/SavedStateKt__SavedState_androidKt;->savedState$default(Ljava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/os/Bundle;
    move-result-object p0
    return-object p0
.end method

.method public final static write(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Landroid/os/Bundle;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroidx/savedstate/SavedStateWriter;",
      "+TT;>;)TT;"
    }
  .end annotation
  .registers 2
  .line 1
    invoke-static { p0, p1 }, Landroidx/savedstate/SavedStateKt__SavedStateKt;->write(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    move-result-object p0
    return-object p0
.end method
