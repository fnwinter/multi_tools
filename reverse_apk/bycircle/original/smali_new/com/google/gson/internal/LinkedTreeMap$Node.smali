.class final Lcom/google/gson/internal/LinkedTreeMap$Node;
.super Ljava/lang/Object;
.implements Ljava/util/Map$Entry;
.source "LinkedTreeMap.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/LinkedTreeMap;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Node"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<K:",
    "Ljava/lang/Object;",
    "V:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Ljava/util/Map$Entry<",
    "TK;TV;>;"
  }
.end annotation

.field final allowNullValue:Z

.field height:I

.field final key:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TK;"
    }
  .end annotation
.end field

.field left:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
.end field

.field next:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
.end field

.field parent:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
.end field

.field prev:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
.end field

.field right:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
.end field

.field value:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TV;"
    }
  .end annotation
.end field

.method constructor <init>(Z)V
  .registers 3
  .line 475
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 476
    iput-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->key:Ljava/lang/Object;
  .line 477
    iput-boolean p1, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->allowNullValue:Z
  .line 478
    iput-object p0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->prev:Lcom/google/gson/internal/LinkedTreeMap$Node;
    iput-object p0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->next:Lcom/google/gson/internal/LinkedTreeMap$Node;
    return-void
.end method

.method constructor <init>(ZLcom/google/gson/internal/LinkedTreeMap$Node;Ljava/lang/Object;Lcom/google/gson/internal/LinkedTreeMap$Node;Lcom/google/gson/internal/LinkedTreeMap$Node;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z",
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;TK;",
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;",
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;)V"
    }
  .end annotation
  .registers 6
  .line 482
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 483
    iput-object p2, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->parent:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .line 484
    iput-object p3, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->key:Ljava/lang/Object;
  .line 485
    iput-boolean p1, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->allowNullValue:Z
    const/4 p1, 1
  .line 486
    iput p1, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->height:I
  .line 487
    iput-object p4, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->next:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .line 488
    iput-object p5, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->prev:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .line 489
    iput-object p0, p5, Lcom/google/gson/internal/LinkedTreeMap$Node;->next:Lcom/google/gson/internal/LinkedTreeMap$Node;
  .line 490
    iput-object p0, p4, Lcom/google/gson/internal/LinkedTreeMap$Node;->prev:Lcom/google/gson/internal/LinkedTreeMap$Node;
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 515
    instance-of v0, p1, Ljava/util/Map$Entry;
    const/4 v1, 0
    if-eqz v0, :L4
  .line 516
    check-cast p1, Ljava/util/Map$Entry;
  .line 517
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->key:Ljava/lang/Object;
    if-nez v0, :L0
    invoke-interface { p1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L4
    goto :L1
  :L0
    invoke-interface { p1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
  :L1
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->value:Ljava/lang/Object;
    if-nez v0, :L2
  .line 518
    invoke-interface { p1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p1
    if-nez p1, :L4
    goto :L3
  :L2
    invoke-interface { p1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L4
  :L3
    const/4 p1, 1
    return p1
  :L4
    return v1
.end method

.method public first()Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
  .registers 4
  .line 536
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->left:Lcom/google/gson/internal/LinkedTreeMap$Node;
    move-object v1, p0
  :L0
    if-eqz v0, :L1
  .line 539
    iget-object v1, v0, Lcom/google/gson/internal/LinkedTreeMap$Node;->left:Lcom/google/gson/internal/LinkedTreeMap$Node;
    move-object v2, v1
    move-object v1, v0
    move-object v0, v2
    goto :L0
  :L1
    return-object v1
.end method

.method public getKey()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TK;"
    }
  .end annotation
  .registers 2
  .line 495
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->key:Ljava/lang/Object;
    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TV;"
    }
  .end annotation
  .registers 2
  .line 500
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->value:Ljava/lang/Object;
    return-object v0
.end method

.method public hashCode()I
  .registers 4
  .line 525
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->key:Ljava/lang/Object;
    const/4 v1, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
  :L1
    iget-object v2, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->value:Ljava/lang/Object;
    if-nez v2, :L2
    goto :L3
  :L2
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v1
  :L3
    xor-int/2addr v0, v1
    return v0
.end method

.method public last()Lcom/google/gson/internal/LinkedTreeMap$Node;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/gson/internal/LinkedTreeMap$Node<",
      "TK;TV;>;"
    }
  .end annotation
  .registers 4
  .line 547
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->right:Lcom/google/gson/internal/LinkedTreeMap$Node;
    move-object v1, p0
  :L0
    if-eqz v0, :L1
  .line 550
    iget-object v1, v0, Lcom/google/gson/internal/LinkedTreeMap$Node;->right:Lcom/google/gson/internal/LinkedTreeMap$Node;
    move-object v2, v1
    move-object v1, v0
    move-object v0, v2
    goto :L0
  :L1
    return-object v1
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)TV;"
    }
  .end annotation
  .registers 3
    if-nez p1, :L1
  .line 505
    iget-boolean v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->allowNullValue:Z
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 506
    new-instance p1, Ljava/lang/NullPointerException;
    const-string/jumbo v0, "value == null"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 508
    iget-object v0, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->value:Ljava/lang/Object;
  .line 509
    iput-object p1, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->value:Ljava/lang/Object;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 530
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->key:Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/gson/internal/LinkedTreeMap$Node;->value:Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
