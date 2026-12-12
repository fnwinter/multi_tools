.class public Lcom/google/android/material/internal/ContextUtils;
.super Ljava/lang/Object;
.source "ContextUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getActivity(Landroid/content/Context;)Landroid/app/Activity;
  .registers 2
  :L0
  .line 41
    instance-of v0, p0, Landroid/content/ContextWrapper;
    if-eqz v0, :L2
  .line 42
    instance-of v0, p0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 43
    check-cast p0, Landroid/app/Activity;
    return-object p0
  :L1
  .line 45
    check-cast p0, Landroid/content/ContextWrapper;
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p0
    goto :L0
  :L2
    const/4 p0, 0
    return-object p0
.end method
