.class final Lcom/angcyo/tablayout/DslTabLayout$onDraw$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function0;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout;->onDraw(Landroid/graphics/Canvas;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function0<",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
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

.field final synthetic $canvas:Landroid/graphics/Canvas;

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;Landroid/graphics/Canvas;)V
  .registers 3
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$onDraw$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    iput-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$onDraw$1;->$canvas:Landroid/graphics/Canvas;
    const/4 p1, 0
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 615
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabLayout$onDraw$1;->invoke()V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method

.method public final invoke()V
  .registers 3
  .line 616
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$onDraw$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->getTabBorder()Lcom/angcyo/tablayout/DslTabBorder;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$onDraw$1;->$canvas:Landroid/graphics/Canvas;
    invoke-virtual { v0, v1 }, Lcom/angcyo/tablayout/DslTabBorder;->drawBorderBackground(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method
