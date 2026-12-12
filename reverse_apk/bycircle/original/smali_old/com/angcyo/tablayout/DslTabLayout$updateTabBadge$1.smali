.class final Lcom/angcyo/tablayout/DslTabLayout$updateTabBadge$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout;->updateTabBadge(ILjava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Lcom/angcyo/tablayout/TabBadgeConfig;",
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
    "Lcom/angcyo/tablayout/TabBadgeConfig;",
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

.field final synthetic $badgeText:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$updateTabBadge$1;->$badgeText:Ljava/lang/String;
    const/4 p1, 1
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 381
    check-cast p1, Lcom/angcyo/tablayout/TabBadgeConfig;
    invoke-virtual { p0, p1 }, Lcom/angcyo/tablayout/DslTabLayout$updateTabBadge$1;->invoke(Lcom/angcyo/tablayout/TabBadgeConfig;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Lcom/angcyo/tablayout/TabBadgeConfig;)V
  .registers 3
    const-string v0, "$this$updateTabBadge"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 382
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabLayout$updateTabBadge$1;->$badgeText:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Lcom/angcyo/tablayout/TabBadgeConfig;->setBadgeText(Ljava/lang/String;)V
    return-void
.end method
