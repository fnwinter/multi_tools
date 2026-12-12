.class public final Lcom/angcyo/tablayout/DslGradientDrawableKt;
.super Ljava/lang/Object;
.source "DslGradientDrawable.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001a\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u001f\u0010\u0000\u001a\u00020\u00012\u0017\u0010\u0002\u001a\u0013\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u00a2\u0006\u0002\u0008\u0006\u00a8\u0006\u0007"
  }
  d2 = {
    "dslGradientDrawable",
    "Landroid/graphics/drawable/GradientDrawable;",
    "action",
    "Lkotlin/Function1;",
    "Lcom/angcyo/tablayout/DslGradientDrawable;",
    "",
    "Lkotlin/ExtensionFunctionType;",
    "TabLayout_release"
  }
  k = 2
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method public final static dslGradientDrawable(Lkotlin/jvm/functions/Function1;)Landroid/graphics/drawable/GradientDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/angcyo/tablayout/DslGradientDrawable;",
      "Lkotlin/Unit;",
      ">;)",
      "Landroid/graphics/drawable/GradientDrawable;"
    }
  .end annotation
  .registers 2
    const-string v0, "action"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 302
    new-instance v0, Lcom/angcyo/tablayout/DslGradientDrawable;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;-><init>()V
  .line 303
    invoke-interface { p0, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .line 304
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->updateOriginDrawable()Landroid/graphics/drawable/GradientDrawable;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-object p0
.end method
