.class final Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2;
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
    "Lcom/angcyo/tablayout/DslSelector;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
  }
  d2 = {
    "<anonymous>",
    "Lcom/angcyo/tablayout/DslSelector;",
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

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 0
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke()Lcom/angcyo/tablayout/DslSelector;
  .registers 5
  .line 172
    new-instance v0, Lcom/angcyo/tablayout/DslSelector;
    invoke-direct { v0 }, Lcom/angcyo/tablayout/DslSelector;-><init>()V
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    check-cast v1, Landroid/view/ViewGroup;
    new-instance v2, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;
    iget-object v3, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-direct { v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v2, Lkotlin/jvm/functions/Function1;
    invoke-virtual { v0, v1, v2 }, Lcom/angcyo/tablayout/DslSelector;->install(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1;)Lcom/angcyo/tablayout/DslSelector;
    move-result-object v0
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 171
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2;->invoke()Lcom/angcyo/tablayout/DslSelector;
    move-result-object v0
    return-object v0
.end method
