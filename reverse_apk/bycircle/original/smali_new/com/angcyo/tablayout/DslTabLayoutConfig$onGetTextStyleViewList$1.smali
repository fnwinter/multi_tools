.class final Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DslTabLayoutConfig.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayoutConfig;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0000\n\u0002\u0010\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
  }
  d2 = {
    "<anonymous>",
    "",
    "<anonymous parameter 0>",
    "Landroid/view/View;",
    "<anonymous parameter 1>",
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

.field public final static INSTANCE:Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;-><init>()V
    sput-object v0, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;->INSTANCE:Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;
    return-void
.end method

.method constructor <init>()V
  .registers 2
    const/4 v0, 2
    invoke-direct { p0, v0 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 171
    check-cast p1, Landroid/view/View;
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p2 }, Ljava/lang/Number;->intValue()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/angcyo/tablayout/DslTabLayoutConfig$onGetTextStyleViewList$1;->invoke(Landroid/view/View;I)Ljava/lang/Void;
    move-result-object p1
    return-object p1
.end method

.method public final invoke(Landroid/view/View;I)Ljava/lang/Void;
  .registers 3
    const-string p2, "<anonymous parameter 0>"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
    return-object p1
.end method
