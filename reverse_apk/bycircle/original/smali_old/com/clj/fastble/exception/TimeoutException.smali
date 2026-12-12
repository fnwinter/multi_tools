.class public Lcom/clj/fastble/exception/TimeoutException;
.super Lcom/clj/fastble/exception/BleException;
.source "TimeoutException.java"

.method public constructor <init>()V
  .registers 3
    const/16 v0, 100
  .line 7
    const-string v1, "Timeout Exception Occurred!"
    invoke-direct { p0, v0, v1 }, Lcom/clj/fastble/exception/BleException;-><init>(ILjava/lang/String;)V
    return-void
.end method
