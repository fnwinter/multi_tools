.class public final Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function1;
.source "SavedState.android.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/savedstate/SavedStateKt__SavedState_androidKt;->savedState$default(Landroid/os/Bundle;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Landroid/os/Bundle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lkotlin/jvm/functions/Function1<",
    "Landroidx/savedstate/SavedStateWriter;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    0,
    0
  }
  xi = 176
.end annotation

.field public final static INSTANCE:Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;
    invoke-direct { v0 }, Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;-><init>()V
    sput-object v0, Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;->INSTANCE:Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 46
    check-cast p1, Landroidx/savedstate/SavedStateWriter;
    invoke-virtual { p1 }, Landroidx/savedstate/SavedStateWriter;->unbox\u002dimpl()Landroid/os/Bundle;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/savedstate/SavedStateKt__SavedState_androidKt$savedState$3;->invoke\u002dxApjlu4(Landroid/os/Bundle;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke\u002dxApjlu4(Landroid/os/Bundle;)V
  .registers 3
    const-string v0, "<this>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
