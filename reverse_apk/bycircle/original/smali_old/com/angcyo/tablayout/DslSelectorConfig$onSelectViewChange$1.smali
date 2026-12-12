.class final Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function4;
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
    "Lkotlin/jvm/functions/Function4<",
    "Landroid/view/View;",
    "Ljava/util/List<",
    "+",
    "Landroid/view/View;",
    ">;",
    "Ljava/lang/Boolean;",
    "Ljava/lang/Boolean;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\t"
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
    "<anonymous parameter 3>",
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

.field public final static INSTANCE:Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;-><init>()V
    sput-object v0, Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;->INSTANCE:Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 4
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
  .line 406
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/util/List;
    check-cast p3, Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    check-cast p4, Ljava/lang/Boolean;
    invoke-virtual { p4 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p4
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/angcyo/tablayout/DslSelectorConfig$onSelectViewChange$1;->invoke(Landroid/view/View;Ljava/util/List;ZZ)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroid/view/View;Ljava/util/List;ZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/List<",
      "+",
      "Landroid/view/View;",
      ">;ZZ)V"
    }
  .end annotation
  .registers 5
    const-string p1, "<anonymous parameter 1>"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
