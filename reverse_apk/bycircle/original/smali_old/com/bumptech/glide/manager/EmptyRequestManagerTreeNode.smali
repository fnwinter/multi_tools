.class final Lcom/bumptech/glide/manager/EmptyRequestManagerTreeNode;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/manager/RequestManagerTreeNode;
.source "EmptyRequestManagerTreeNode.java"

.method constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getDescendants()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Lcom/bumptech/glide/RequestManager;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 13
    invoke-static { }, Ljava/util/Collections;->emptySet()Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method
