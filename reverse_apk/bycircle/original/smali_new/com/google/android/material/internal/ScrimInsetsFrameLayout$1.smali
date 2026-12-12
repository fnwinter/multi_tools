.class Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;
.super Ljava/lang/Object;
.implements Landroidx/core/view/OnApplyWindowInsetsListener;
.source "ScrimInsetsFrameLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/internal/ScrimInsetsFrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;

.method constructor <init>(Lcom/google/android/material/internal/ScrimInsetsFrameLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 76
    iput-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
  .registers 7
  .line 80
    iget-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    iget-object p1, p1, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->insets:Landroid/graphics/Rect;
    if-nez p1, :L0
  .line 81
    iget-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p1, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->insets:Landroid/graphics/Rect;
  :L0
  .line 83
    iget-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    iget-object p1, p1, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->insets:Landroid/graphics/Rect;
  .line 84
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v0
  .line 85
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v1
  .line 86
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v2
  .line 87
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I
    move-result v3
  .line 83
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Rect;->set(IIII)V
  .line 88
    iget-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->onInsetsChanged(Landroidx/core/view/WindowInsetsCompat;)V
  .line 89
    iget-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->hasSystemWindowInsets()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    iget-object v0, v0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->insetForeground:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L1
    goto :L2
  :L1
    const/4 v0, 0
    goto :L3
  :L2
    const/4 v0, 1
  :L3
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->setWillNotDraw(Z)V
  .line 90
    iget-object p1, p0, Lcom/google/android/material/internal/ScrimInsetsFrameLayout$1;->this$0:Lcom/google/android/material/internal/ScrimInsetsFrameLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/internal/ScrimInsetsFrameLayout;->postInvalidateOnAnimation()V
  .line 91
    invoke-virtual { p2 }, Landroidx/core/view/WindowInsetsCompat;->consumeSystemWindowInsets()Landroidx/core/view/WindowInsetsCompat;
    move-result-object p1
    return-object p1
.end method
