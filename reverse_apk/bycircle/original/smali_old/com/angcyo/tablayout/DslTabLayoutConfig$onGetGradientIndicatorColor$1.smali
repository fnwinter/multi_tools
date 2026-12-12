.class final Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetGradientIndicatorColor$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function3;
.source "DslTabLayoutConfig.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayoutConfig;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function3<",
    "Ljava/lang/Integer;",
    "Ljava/lang/Integer;",
    "Ljava/lang/Float;",
    "Ljava/lang/Integer;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0012\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
  }
  d2 = {
    "<anonymous>",
    "",
    "fromIndex",
    "toIndex",
    "positionOffset",
    "",
    "invoke",
    "(IIF)Ljava/lang/Integer;"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayoutConfig;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetGradientIndicatorColor$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    const/4 p1, 3
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(IIF)Ljava/lang/Integer;
  .registers 4
  .line 225
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetGradientIndicatorColor$1;->this$0:Lcom/angcyo/tablayout/DslTabLayoutConfig;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabLayoutConfig;->getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabIndicator()Lcom/angcyo/tablayout/DslTabIndicator;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getIndicatorColor()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
  .line 224
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    check-cast p3, Ljava/lang/Number;
    invoke-virtual { p3 }, Ljava/lang/Number;->floatValue()F
    move-result p3
    invoke-virtual { p0, p1, p2, p3 }, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetGradientIndicatorColor$1;->invoke(IIF)Ljava/lang/Integer;
    move-result-object p1
    return-object p1
.end method
