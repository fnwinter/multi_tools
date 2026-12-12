.class Lcom/google/android/material/color/DynamicColors$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
.source "DynamicColors.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/DynamicColors;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public isSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
