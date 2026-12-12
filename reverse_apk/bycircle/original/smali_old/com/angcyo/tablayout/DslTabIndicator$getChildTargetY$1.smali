.class final Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DslTabIndicator.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabIndicator;->getChildTargetY(II)I
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Landroid/view/View;",
    "Landroid/view/View;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
  }
  d2 = {
    "<anonymous>",
    "",
    "childView",
    "Landroid/view/View;",
    "contentChildView",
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

.field final synthetic $gravity:I

.field final synthetic $result:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabIndicator;

.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;ILcom/angcyo/tablayout/DslTabIndicator;)V
  .registers 4
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->$result:Lkotlin/jvm/internal/Ref$IntRef;
    iput p2, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->$gravity:I
    iput-object p3, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->this$0:Lcom/angcyo/tablayout/DslTabIndicator;
    const/4 p1, 2
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 414
    check-cast p1, Landroid/view/View;
    check-cast p2, Landroid/view/View;
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->invoke(Landroid/view/View;Landroid/view/View;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Landroid/view/View;Landroid/view/View;)V
  .registers 7
    const-string v0, "childView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 415
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->$result:Lkotlin/jvm/internal/Ref$IntRef;
    const/4 v1, 1
    const/4 v2, 2
    if-nez p2, :L2
  .line 416
    iget p2, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->$gravity:I
    if-eq p2, v1, :L1
    if-eq p2, v2, :L0
  .line 419
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->this$0:Lcom/angcyo/tablayout/DslTabIndicator;
    invoke-virtual { v1, p1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getChildTargetPaddingTop(Landroid/view/View;)I
    move-result v1
    add-int/2addr p2, v1
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->this$0:Lcom/angcyo/tablayout/DslTabIndicator;
    invoke-virtual { v1, p1 }, Lcom/angcyo/tablayout/DslTabIndicator;->getChildTargetHeight(Landroid/view/View;)I
    move-result p1
    div-int/2addr p1, v2
    goto :L4
  :L0
  .line 418
    invoke-virtual { p1 }, Landroid/view/View;->getBottom()I
    move-result p2
    goto :L7
  :L1
  .line 417
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
    goto :L7
  :L2
  .line 424
    iget v3, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->$gravity:I
    if-eq v3, v1, :L5
    if-eq v3, v2, :L3
  .line 427
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v1
    add-int/2addr p1, v1
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->this$0:Lcom/angcyo/tablayout/DslTabIndicator;
    invoke-virtual { v1, p2 }, Lcom/angcyo/tablayout/DslTabIndicator;->getChildTargetPaddingTop(Landroid/view/View;)I
    move-result v1
    add-int/2addr p1, v1
  .line 429
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabIndicator$getChildTargetY$1;->this$0:Lcom/angcyo/tablayout/DslTabIndicator;
    invoke-virtual { v1, p2 }, Lcom/angcyo/tablayout/DslTabIndicator;->getChildTargetHeight(Landroid/view/View;)I
    move-result p2
    div-int/2addr p2, v2
    goto :L6
  :L3
  .line 426
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p2
    invoke-virtual { p1 }, Landroid/view/View;->getBottom()I
    move-result p1
  :L4
    add-int/2addr p2, p1
    goto :L7
  :L5
  .line 425
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result p2
  :L6
    add-int/2addr p2, p1
  :L7
  .line 415
    iput p2, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    return-void
.end method
