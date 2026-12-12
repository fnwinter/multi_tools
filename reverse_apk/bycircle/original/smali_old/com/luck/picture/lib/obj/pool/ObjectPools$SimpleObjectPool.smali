.class public Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;
.super Ljava/lang/Object;
.implements Lcom/luck/picture/lib/obj/pool/ObjectPools$Pool;
.source "ObjectPools.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/obj/pool/ObjectPools;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SimpleObjectPool"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/luck/picture/lib/obj/pool/ObjectPools$Pool<",
    "TT;>;"
  }
.end annotation

.field private final mPool:Ljava/util/LinkedList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedList<",
      "TT;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->mPool:Ljava/util/LinkedList;
    return-void
.end method

.method private isInPool(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .registers 3
  .line 58
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->mPool:Ljava/util/LinkedList;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public acquire()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->mPool:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->poll()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public destroy()V
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->mPool:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->clear()V
    return-void
.end method

.method public release(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .registers 3
  .line 46
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->isInPool(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 49
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->mPool:Ljava/util/LinkedList;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method
