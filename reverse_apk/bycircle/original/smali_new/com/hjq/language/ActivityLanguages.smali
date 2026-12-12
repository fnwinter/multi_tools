.class final Lcom/hjq/language/ActivityLanguages;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.source "ActivityLanguages.java"

.method constructor <init>()V
  .registers 1
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static inject(Landroid/app/Application;)V
  .registers 2
  .line 16
    new-instance v0, Lcom/hjq/language/ActivityLanguages;
    invoke-direct { v0 }, Lcom/hjq/language/ActivityLanguages;-><init>()V
    invoke-virtual { p0, v0 }, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
  .registers 3
  .line 21
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->updateAppLanguage(Landroid/content/Context;)V
  .line 22
    invoke-virtual { p1 }, Landroid/app/Activity;->getApplication()Landroid/app/Application;
    move-result-object p1
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->updateAppLanguage(Landroid/content/Context;)V
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
  .registers 2
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
  .registers 2
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
  .registers 2
  .line 30
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->updateAppLanguage(Landroid/content/Context;)V
  .line 31
    invoke-virtual { p1 }, Landroid/app/Activity;->getApplication()Landroid/app/Application;
    move-result-object p1
    invoke-static { p1 }, Lcom/hjq/language/MultiLanguages;->updateAppLanguage(Landroid/content/Context;)V
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
  .registers 3
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
  .registers 2
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
  .registers 2
    return-void
.end method
