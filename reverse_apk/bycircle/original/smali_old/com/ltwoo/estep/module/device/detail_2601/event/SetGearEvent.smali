.class public Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;
.super Ljava/lang/Object;
.source "SetGearEvent.java"

.field public gear:I

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "gear"
    }
  .end annotation
  .registers 2
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 7
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;->gear:I
    return-void
.end method
