.class final Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2;->invoke()Lcom/angcyo/tablayout/DslSelector;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Lcom/angcyo/tablayout/DslSelectorConfig;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
  }
  d2 = {
    "<anonymous>",
    "",
    "Lcom/angcyo/tablayout/DslSelectorConfig;",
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
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, 1
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 172
    check-cast p1, Lcom/angcyo/tablayout/DslSelectorConfig;
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->invoke(Lcom/angcyo/tablayout/DslSelectorConfig;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Lcom/angcyo/tablayout/DslSelectorConfig;)V
  .registers 4
    const-string v0, "$this$install"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 173
    new-instance v0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$1;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-direct { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$1;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v0, Lkotlin/jvm/functions/Function3;
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslSelectorConfig;->setOnStyleItemView(Lkotlin/jvm/functions/Function3;)V
  .line 176
    new-instance v0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$2;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-direct { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$2;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v0, Lkotlin/jvm/functions/Function4;
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslSelectorConfig;->setOnSelectItemView(Lkotlin/jvm/functions/Function4;)V
  .line 180
    new-instance v0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$3;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-direct { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$3;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v0, Lkotlin/jvm/functions/Function4;
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslSelectorConfig;->setOnSelectViewChange(Lkotlin/jvm/functions/Function4;)V
  .line 188
    new-instance v0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-direct { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout$dslSelector$2$1$4;-><init>(Lcom/angcyo/tablayout/DslTabLayout;)V
    check-cast v0, Lkotlin/jvm/functions/Function4;
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/DslSelectorConfig;->setOnSelectIndexChange(Lkotlin/jvm/functions/Function4;)V
    return-void
.end method
