.class public final Lcom/lxj/easyadapter/EasyAdapter$1;
.super Ljava/lang/Object;
.implements Lcom/lxj/easyadapter/ItemDelegate;
.source "EasyAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/easyadapter/EasyAdapter;-><init>(Ljava/util/List;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/lxj/easyadapter/ItemDelegate<",
    "TT;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001J%\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00028\u00002\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a2\u0006\u0002\u0010\tJ3\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00028\u00002\u0006\u0010\u0007\u001a\u00020\u00082\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cH\u0016\u00a2\u0006\u0002\u0010\u000eJ\u0008\u0010\u000f\u001a\u00020\u0008H\u0016J\u001d\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00028\u00002\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a2\u0006\u0002\u0010\u0013\u00a8\u0006\u0014"
  }
  d2 = {
    "com/lxj/easyadapter/EasyAdapter$1",
    "Lcom/lxj/easyadapter/ItemDelegate;",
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

.field final synthetic this$0:Lcom/lxj/easyadapter/EasyAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/lxj/easyadapter/EasyAdapter<",
      "TT;>;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/lxj/easyadapter/EasyAdapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/EasyAdapter<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/lxj/easyadapter/EasyAdapter$1;->this$0:Lcom/lxj/easyadapter/EasyAdapter;
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ViewHolder;",
      "TT;I)V"
    }
  .end annotation
  .registers 5
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 16
    iget-object v0, p0, Lcom/lxj/easyadapter/EasyAdapter$1;->this$0:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/lxj/easyadapter/EasyAdapter;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    return-void
.end method

.method public bindWithPayloads(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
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
  .registers 6
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 21
    iget-object v0, p0, Lcom/lxj/easyadapter/EasyAdapter$1;->this$0:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/lxj/easyadapter/EasyAdapter;->bindWithPayloads(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
    return-void
.end method

.method public getLayoutId()I
  .registers 2
  .line 24
    iget-object v0, p0, Lcom/lxj/easyadapter/EasyAdapter$1;->this$0:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { v0 }, Lcom/lxj/easyadapter/EasyAdapter;->getMLayoutId()I
    move-result v0
    return v0
.end method

.method public isThisType(Ljava/lang/Object;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;I)Z"
    }
  .end annotation
  .registers 3
    const/4 p1, 1
    return p1
.end method
