.class Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorUnlabeledTransform;
.super Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
.source "NavigationBarItemView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/navigation/NavigationBarItemView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ActiveIndicatorUnlabeledTransform"
.end annotation

.method private constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 1476
    invoke-direct { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;-><init>(Lcom/google/android/material/navigation/NavigationBarItemView$1;)V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/navigation/NavigationBarItemView$1;)V
  .registers 2
  .line 1476
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorUnlabeledTransform;-><init>()V
    return-void
.end method

.method protected calculateScaleY(F)F
  .registers 2
  .line 1480
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorUnlabeledTransform;->calculateScaleX(F)F
    move-result p1
    return p1
.end method
