.class public Lcom/ltwoo/estep/ble/BleAnswerEvent;
.super Ljava/lang/Object;
.source "BleAnswerEvent.java"

.field public content:Ljava/lang/String;

.field public title:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "content"
    }
  .end annotation
  .registers 3
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 8
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
  .line 9
    iput-object p2, p0, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    return-void
.end method
