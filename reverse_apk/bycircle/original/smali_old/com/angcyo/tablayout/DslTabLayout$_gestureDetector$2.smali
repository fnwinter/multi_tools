.class final Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;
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
    "Landroidx/core/view/GestureDetectorCompat;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
    "Landroidx/core/view/GestureDetectorCompat;",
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

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method constructor <init>(Landroid/content/Context;Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 3
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;->$context:Landroid/content/Context;
    iput-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 0
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke()Landroidx/core/view/GestureDetectorCompat;
  .registers 5
  .line 1492
    new-instance v0, Landroidx/core/view/GestureDetectorCompat;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;->$context:Landroid/content/Context;
    new-instance v2, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;
    iget-object v3, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-direct { v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v2, Landroid/view/GestureDetector$OnGestureListener;
    invoke-direct { v0, v1, v2 }, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 1491
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;->invoke()Landroidx/core/view/GestureDetectorCompat;
    move-result-object v0
    return-object v0
.end method
