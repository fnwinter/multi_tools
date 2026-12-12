.class final Lcom/google/gson/internal/LinkedTreeMap$KeySet;
.super Ljava/util/AbstractSet;
.source "LinkedTreeMap.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/LinkedTreeMap;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16
  name = "KeySet"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/util/AbstractSet<",
    "TK;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/google/gson/internal/LinkedTreeMap;

.method constructor <init>(Lcom/google/gson/internal/LinkedTreeMap;)V
  .registers 2
  .line 634
    iput-object p1, p0, Lcom/google/gson/internal/LinkedTreeMap$KeySet;->this$0:Lcom/google/gson/internal/LinkedTreeMap;
    invoke-direct { p0 }, Ljava/util/AbstractSet;-><init>()V
    return-void
.end method

.method public clear()V
  .registers 2
  .line 662
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$KeySet;->this$0:Lcom/google/gson/internal/LinkedTreeMap;
    invoke-virtual { v0 }, Lcom/google/gson/internal/LinkedTreeMap;->clear()V
    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
  .registers 3
  .line 652
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$KeySet;->this$0:Lcom/google/gson/internal/LinkedTreeMap;
    invoke-virtual { v0, p1 }, Lcom/google/gson/internal/LinkedTreeMap;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public iterator()Ljava/util/Iterator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Iterator<",
      "TK;>;"
    }
  .end annotation
  .registers 2
  .line 642
    new-instance v0, Lcom/google/gson/internal/LinkedTreeMap$KeySet$1;
    invoke-direct { v0, p0 }, Lcom/google/gson/internal/LinkedTreeMap$KeySet$1;-><init>(Lcom/google/gson/internal/LinkedTreeMap$KeySet;)V
    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
  .registers 3
  .line 657
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$KeySet;->this$0:Lcom/google/gson/internal/LinkedTreeMap;
    invoke-virtual { v0, p1 }, Lcom/google/gson/internal/LinkedTreeMap;->removeInternalByKey(Ljava/lang/Object;)Lcom/google/gson/internal/LinkedTreeMap$Node;
    move-result-object p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public size()I
  .registers 2
  .line 637
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$KeySet;->this$0:Lcom/google/gson/internal/LinkedTreeMap;
    iget v0, v0, Lcom/google/gson/internal/LinkedTreeMap;->size:I
    return v0
.end method
