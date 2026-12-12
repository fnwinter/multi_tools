.class public Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
.super Ljava/lang/Object;
.source "AnimatorDurationScaleProvider.java"

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getSystemAnimatorDurationScale(Landroid/content/ContentResolver;)F
  .registers 4
  .line 36
    const-string v0, "animator_duration_scale"
    const/high16 v1, 16256
    invoke-static { p1, v0, v1 }, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F
    move-result p1
    return p1
.end method
