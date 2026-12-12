.class public Lcom/ltwoo/estep/module/dfu/DfuService;
.super Lno/nordicsemi/android/dfu/DfuBaseService;
.source "DfuService.java"

.method public constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Lno/nordicsemi/android/dfu/DfuBaseService;-><init>()V
    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "newBase"
    }
  .end annotation
  .registers 2
  .line 61
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->attach(Landroid/content/Context;)Landroid/content/Context;
    move-result-object p1
    invoke-super { p0, p1 }, Lno/nordicsemi/android/dfu/DfuBaseService;->attachBaseContext(Landroid/content/Context;)V
    return-void
.end method

.method protected getNotificationTarget()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "+",
      "Landroid/app/Activity;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 50
    const-class v0, Lcom/ltwoo/estep/module/dfu/NotificationActivity;
    return-object v0
.end method

.method protected isDebug()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
