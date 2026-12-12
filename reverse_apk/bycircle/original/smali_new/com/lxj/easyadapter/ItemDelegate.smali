.class public interface abstract Lcom/lxj/easyadapter/ItemDelegate;
.super Ljava/lang/Object;
.source "ItemDelegate.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/lxj/easyadapter/ItemDelegate$DefaultImpls;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008f\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u00020\u0002J%\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00028\u00002\u0006\u0010\u0008\u001a\u00020\tH&\u00a2\u0006\u0002\u0010\nJ3\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00028\u00002\u0006\u0010\u0008\u001a\u00020\t2\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00020\rH\u0016\u00a2\u0006\u0002\u0010\u000eJ\u0008\u0010\u000f\u001a\u00020\tH&J\u001d\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00028\u00002\u0006\u0010\u0008\u001a\u00020\tH&\u00a2\u0006\u0002\u0010\u0013\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/lxj/easyadapter/ItemDelegate;",
    "T",
    "",
    "bind",
    "",
    "holder",
    "Lcom/lxj/easyadapter/ViewHolder;",
    "t",
    "position",
    "",
    "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V",
    "bindWithPayloads",
    "payloads",
    "",
    "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V",
    "getLayoutId",
    "isThisType",
    "",
    "item",
    "(Ljava/lang/Object;I)Z",
    "easy-adapter_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method public abstract bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ViewHolder;",
      "TT;I)V"
    }
  .end annotation
.end method

.method public abstract bindWithPayloads(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ViewHolder;",
      "TT;I",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
.end method

.method public abstract getLayoutId()I
.end method

.method public abstract isThisType(Ljava/lang/Object;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;I)Z"
    }
  .end annotation
.end method
