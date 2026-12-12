.class public Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;
.super Ljava/lang/Object;
.source "PasswordEvent.java"

.field public password:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "password"
    }
  .end annotation
  .registers 2
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 7
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;->password:Ljava/lang/String;
    return-void
.end method
