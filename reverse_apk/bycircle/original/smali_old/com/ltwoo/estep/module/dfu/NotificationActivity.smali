.class public Lcom/ltwoo/estep/module/dfu/NotificationActivity;
.super Landroid/app/Activity;
.source "NotificationActivity.java"

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "savedInstanceState"
    }
  .end annotation
  .registers 5
  .line 35
    invoke-super { p0, p1 }, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/NotificationActivity;->isTaskRoot()Z
    move-result p1
    if-eqz p1, :L1
  .line 39
    new-instance p1, Landroid/content/Intent;
    const-class v0, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-direct { p1, p0, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/high16 v0, 4096
  .line 40
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
  .line 41
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/NotificationActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/NotificationActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;
    move-result-object v1
    if-eqz v1, :L0
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/NotificationActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;
  :L0
    const/4 v1, 2
  .line 44
    new-array v1, v1, [Landroid/content/Intent;
    const/4 v2, 0
    aput-object p1, v1, v2
    const/4 p1, 1
    aput-object v0, v1, p1
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/NotificationActivity;->startActivities([Landroid/content/Intent;)V
  :L1
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/NotificationActivity;->finish()V
    return-void
.end method
