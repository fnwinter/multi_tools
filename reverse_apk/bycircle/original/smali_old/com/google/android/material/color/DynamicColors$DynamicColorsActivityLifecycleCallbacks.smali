.class Lcom/google/android/material/color/DynamicColors$DynamicColorsActivityLifecycleCallbacks;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.source "DynamicColors.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/DynamicColors;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "DynamicColorsActivityLifecycleCallbacks"
.end annotation

.field private final dynamicColorsOptions:Lcom/google/android/material/color/DynamicColorsOptions;

.method constructor <init>(Lcom/google/android/material/color/DynamicColorsOptions;)V
  .registers 2
  .line 444
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 445
    iput-object p1, p0, Lcom/google/android/material/color/DynamicColors$DynamicColorsActivityLifecycleCallbacks;->dynamicColorsOptions:Lcom/google/android/material/color/DynamicColorsOptions;
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
  .registers 3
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

.method public onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
  .registers 3
  .line 451
    iget-object p2, p0, Lcom/google/android/material/color/DynamicColors$DynamicColorsActivityLifecycleCallbacks;->dynamicColorsOptions:Lcom/google/android/material/color/DynamicColorsOptions;
    invoke-static { p1, p2 }, Lcom/google/android/material/color/DynamicColors;->applyToActivityIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
  .registers 2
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
