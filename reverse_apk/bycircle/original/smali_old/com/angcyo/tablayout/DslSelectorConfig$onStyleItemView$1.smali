.class final Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function3;
.source "DslSelector.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslSelectorConfig;-><init>()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function3<",
    "Landroid/view/View;",
    "Ljava/lang/Integer;",
    "Ljava/lang/Boolean;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001a\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\u0008"
  }
  d2 = {
    "<anonymous>",
    "",
    "<anonymous parameter 0>",
    "Landroid/view/View;",
    "<anonymous parameter 1>",
    "",
    "<anonymous parameter 2>",
    "",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;-><init>()V
    sput-object v0, Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;->INSTANCE:Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 3
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
  .line 395
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    check-cast p3, Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    invoke-virtual { p0, p1, p2, p3 }, Lcom/angcyo/tablayout/DslSelectorConfig$onStyleItemView$1;->invoke(Landroid/view/View;IZ)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroid/view/View;IZ)V
  .registers 4
    const-string p2, "<anonymous parameter 0>"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
