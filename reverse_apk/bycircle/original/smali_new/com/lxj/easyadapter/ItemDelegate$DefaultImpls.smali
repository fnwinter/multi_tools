.class public final Lcom/lxj/easyadapter/ItemDelegate$DefaultImpls;
.super Ljava/lang/Object;
.source "ItemDelegate.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/easyadapter/ItemDelegate;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "DefaultImpls"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method public static bindWithPayloads(Lcom/lxj/easyadapter/ItemDelegate;Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;",
      "Lcom/lxj/easyadapter/ViewHolder;",
      "TT;I",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string/jumbo v0, "this"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 15
    invoke-interface { p0, p1, p2, p3 }, Lcom/lxj/easyadapter/ItemDelegate;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    return-void
.end method
