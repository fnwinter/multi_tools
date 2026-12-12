.class public Lcom/ltwoo/estep/ble/ObserverManager;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/ble/Observable;
.source "ObserverManager.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/ble/ObserverManager$ObserverManagerHolder;
  }
.end annotation

.field private final observers:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/ble/Observer;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/ble/ObserverManager;->observers:Ljava/util/List;
    return-void
.end method

.method public static getInstance()Lcom/ltwoo/estep/ble/ObserverManager;
  .registers 1
  .line 13
    invoke-static { }, Lcom/ltwoo/estep/ble/ObserverManager$ObserverManagerHolder;->\u002d$$Nest$sfgetsObserverManager()Lcom/ltwoo/estep/ble/ObserverManager;
    move-result-object v0
    return-object v0
.end method

.method public addObserver(Lcom/ltwoo/estep/ble/Observer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "obj"
    }
  .end annotation
  .registers 3
  .line 24
    iget-object v0, p0, Lcom/ltwoo/estep/ble/ObserverManager;->observers:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public deleteObserver(Lcom/ltwoo/estep/ble/Observer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "obj"
    }
  .end annotation
  .registers 3
  .line 29
    iget-object v0, p0, Lcom/ltwoo/estep/ble/ObserverManager;->observers:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
    move-result v0
    if-ltz v0, :L0
  .line 31
    iget-object v0, p0, Lcom/ltwoo/estep/ble/ObserverManager;->observers:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method public notifyObserver(Lcom/clj/fastble/data/BleDevice;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bleDevice"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  :L0
  .line 37
    iget-object v1, p0, Lcom/ltwoo/estep/ble/ObserverManager;->observers:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L1
  .line 38
    iget-object v1, p0, Lcom/ltwoo/estep/ble/ObserverManager;->observers:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/ble/Observer;
  .line 39
    invoke-interface { v1, p1 }, Lcom/ltwoo/estep/ble/Observer;->disConnected(Lcom/clj/fastble/data/BleDevice;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method
