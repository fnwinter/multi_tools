.class public Lcom/luck/picture/lib/config/SelectorProviders;
.super Ljava/lang/Object;
.source "SelectorProviders.java"

.field private static volatile selectorProviders:Lcom/luck/picture/lib/config/SelectorProviders;

.field private final selectionConfigsQueue:Ljava/util/LinkedList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedList<",
      "Lcom/luck/picture/lib/config/SelectorConfig;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    return-void
.end method

.method public static getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
  .catchall { :L0 .. :L3 } :L2
  .registers 2
  .line 43
    sget-object v0, Lcom/luck/picture/lib/config/SelectorProviders;->selectorProviders:Lcom/luck/picture/lib/config/SelectorProviders;
    if-nez v0, :L4
  .line 44
    const-class v0, Lcom/luck/picture/lib/config/SelectorProviders;
    monitor-enter v0
  :L0
  .line 45
    sget-object v1, Lcom/luck/picture/lib/config/SelectorProviders;->selectorProviders:Lcom/luck/picture/lib/config/SelectorProviders;
    if-nez v1, :L1
  .line 46
    new-instance v1, Lcom/luck/picture/lib/config/SelectorProviders;
    invoke-direct { v1 }, Lcom/luck/picture/lib/config/SelectorProviders;-><init>()V
    sput-object v1, Lcom/luck/picture/lib/config/SelectorProviders;->selectorProviders:Lcom/luck/picture/lib/config/SelectorProviders;
  :L1
  .line 48
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
  .line 50
    sget-object v0, Lcom/luck/picture/lib/config/SelectorProviders;->selectorProviders:Lcom/luck/picture/lib/config/SelectorProviders;
    return-object v0
.end method

.method public addSelectorConfigQueue(Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 3
  .line 15
    iget-object v0, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public destroy()V
  .registers 3
  .line 23
    invoke-virtual { p0 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    if-eqz v0, :L0
  .line 25
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->destroy()V
  .line 26
    iget-object v1, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v1, v0 }, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method public getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 2
  .line 19
    iget-object v0, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->size()I
    move-result v0
    if-lez v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/config/SelectorConfig;
    return-object v0
  :L0
    new-instance v0, Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-direct { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;-><init>()V
    return-object v0
.end method

.method public reset()V
  .registers 3
    const/4 v0, 0
  :L0
  .line 31
    iget-object v1, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v1 }, Ljava/util/LinkedList;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 32
    iget-object v1, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v1, v0 }, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/config/SelectorConfig;
    if-eqz v1, :L1
  .line 34
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->destroy()V
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 37
    iget-object v0, p0, Lcom/luck/picture/lib/config/SelectorProviders;->selectionConfigsQueue:Ljava/util/LinkedList;
    invoke-virtual { v0 }, Ljava/util/LinkedList;->clear()V
    return-void
.end method
