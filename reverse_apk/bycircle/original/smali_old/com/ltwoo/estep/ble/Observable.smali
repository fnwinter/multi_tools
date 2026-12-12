.class public interface abstract Lcom/ltwoo/estep/ble/Observable;
.super Ljava/lang/Object;
.source "Observable.java"

.method public abstract addObserver(Lcom/ltwoo/estep/ble/Observer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "obj"
    }
  .end annotation
.end method

.method public abstract deleteObserver(Lcom/ltwoo/estep/ble/Observer;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "obj"
    }
  .end annotation
.end method

.method public abstract notifyObserver(Lcom/clj/fastble/data/BleDevice;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bleDevice"
    }
  .end annotation
.end method
