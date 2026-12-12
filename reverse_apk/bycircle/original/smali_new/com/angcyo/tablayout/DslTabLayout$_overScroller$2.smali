.class final Lcom/angcyo/tablayout/DslTabLayout$_overScroller$2;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function0;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function0<",
    "Landroid/widget/OverScroller;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
    "Landroid/widget/OverScroller;",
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

.field final synthetic $context:Landroid/content/Context;

.method constructor <init>(Landroid/content/Context;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_overScroller$2;->$context:Landroid/content/Context;
    const/4 p1, 0
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke()Landroid/widget/OverScroller;
  .registers 3
  .line 1487
    new-instance v0, Landroid/widget/OverScroller;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$_overScroller$2;->$context:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 1486
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabLayout$_overScroller$2;->invoke()Landroid/widget/OverScroller;
    move-result-object v0
    return-object v0
.end method
