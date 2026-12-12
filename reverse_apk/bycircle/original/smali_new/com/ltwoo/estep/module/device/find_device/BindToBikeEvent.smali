.class public Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;
.super Ljava/lang/Object;
.source "BindToBikeEvent.java"

.field public sn:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "sn"
    }
  .end annotation
  .registers 2
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;->sn:Ljava/lang/String;
    return-void
.end method
