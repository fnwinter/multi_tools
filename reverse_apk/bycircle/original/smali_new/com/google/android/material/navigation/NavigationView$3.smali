.class Lcom/google/android/material/navigation/NavigationView$3;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "NavigationView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/navigation/NavigationView;->setupInsetScrimsListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/navigation/NavigationView;

.method constructor <init>(Lcom/google/android/material/navigation/NavigationView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1113
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 8
  .line 1116
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v0 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/navigation/NavigationView;->getLocationOnScreen([I)V
  .line 1117
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v0 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v0
    const/4 v1, 1
    aget v0, v0, v1
    const/4 v2, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 1118
    iget-object v3, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v3 }, Lcom/google/android/material/navigation/NavigationView;->access$300(Lcom/google/android/material/navigation/NavigationView;)Lcom/google/android/material/internal/NavigationMenuPresenter;
    move-result-object v3
    invoke-virtual { v3, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter;->setBehindStatusBar(Z)V
  .line 1119
    iget-object v3, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    if-eqz v0, :L2
    invoke-virtual { v3 }, Lcom/google/android/material/navigation/NavigationView;->isTopInsetScrimEnabled()Z
    move-result v0
    if-eqz v0, :L2
    move v0, v1
    goto :L3
  :L2
    move v0, v2
  :L3
    invoke-virtual { v3, v0 }, Lcom/google/android/material/navigation/NavigationView;->setDrawTopInsetForeground(Z)V
  .line 1121
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationView;->getLayoutDirection()I
    move-result v0
    if-ne v0, v1, :L4
    move v0, v1
    goto :L5
  :L4
    move v0, v2
  :L5
  .line 1124
    iget-object v3, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v3 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v3
    aget v3, v3, v2
    if-eqz v3, :L7
    iget-object v3, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v3 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v3
    aget v3, v3, v2
    iget-object v4, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-virtual { v4 }, Lcom/google/android/material/navigation/NavigationView;->getWidth()I
    move-result v4
    add-int/2addr v3, v4
    if-nez v3, :L6
    goto :L7
  :L6
    move v3, v2
    goto :L8
  :L7
    move v3, v1
  :L8
  .line 1125
    iget-object v4, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    if-eqz v3, :L11
    if-eqz v0, :L9
  .line 1126
    invoke-virtual { v4 }, Lcom/google/android/material/navigation/NavigationView;->isEndInsetScrimEnabled()Z
    move-result v3
    if-eqz v3, :L11
    goto :L10
  :L9
    invoke-virtual { v4 }, Lcom/google/android/material/navigation/NavigationView;->isStartInsetScrimEnabled()Z
    move-result v3
    if-eqz v3, :L11
  :L10
    move v3, v1
    goto :L12
  :L11
    move v3, v2
  :L12
  .line 1125
    invoke-virtual { v4, v3 }, Lcom/google/android/material/navigation/NavigationView;->setDrawLeftInsetForeground(Z)V
  .line 1128
    iget-object v3, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-virtual { v3 }, Lcom/google/android/material/navigation/NavigationView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/google/android/material/internal/ContextUtils;->getActivity(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v3
    if-eqz v3, :L25
  .line 1130
    invoke-static { v3 }, Lcom/google/android/material/internal/WindowUtils;->getCurrentWindowBounds(Landroid/content/Context;)Landroid/graphics/Rect;
    move-result-object v4
  .line 1132
    invoke-virtual { v4 }, Landroid/graphics/Rect;->height()I
    move-result v5
    iget-object v6, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-virtual { v6 }, Lcom/google/android/material/navigation/NavigationView;->getHeight()I
    move-result v6
    sub-int/2addr v5, v6
    iget-object v6, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v6 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v6
    aget v6, v6, v1
    if-ne v5, v6, :L13
    move v5, v1
    goto :L14
  :L13
    move v5, v2
  :L14
  .line 1134
    invoke-virtual { v3 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/Window;->getNavigationBarColor()I
    move-result v3
    invoke-static { v3 }, Landroid/graphics/Color;->alpha(I)I
    move-result v3
    if-eqz v3, :L15
    move v3, v1
    goto :L16
  :L15
    move v3, v2
  :L16
  .line 1135
    iget-object v6, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    if-eqz v5, :L17
    if-eqz v3, :L17
  .line 1136
    invoke-virtual { v6 }, Lcom/google/android/material/navigation/NavigationView;->isBottomInsetScrimEnabled()Z
    move-result v3
    if-eqz v3, :L17
    move v3, v1
    goto :L18
  :L17
    move v3, v2
  :L18
  .line 1135
    invoke-virtual { v6, v3 }, Lcom/google/android/material/navigation/NavigationView;->setDrawBottomInsetForeground(Z)V
  .line 1141
    invoke-virtual { v4 }, Landroid/graphics/Rect;->width()I
    move-result v3
    iget-object v5, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v5 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v5
    aget v5, v5, v2
    if-eq v3, v5, :L20
  .line 1142
    invoke-virtual { v4 }, Landroid/graphics/Rect;->width()I
    move-result v3
    iget-object v4, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-virtual { v4 }, Lcom/google/android/material/navigation/NavigationView;->getWidth()I
    move-result v4
    sub-int/2addr v3, v4
    iget-object v4, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    invoke-static { v4 }, Lcom/google/android/material/navigation/NavigationView;->access$200(Lcom/google/android/material/navigation/NavigationView;)[I
    move-result-object v4
    aget v4, v4, v2
    if-ne v3, v4, :L19
    goto :L20
  :L19
    move v3, v2
    goto :L21
  :L20
    move v3, v1
  :L21
  .line 1144
    iget-object v4, p0, Lcom/google/android/material/navigation/NavigationView$3;->this$0:Lcom/google/android/material/navigation/NavigationView;
    if-eqz v3, :L23
    if-eqz v0, :L22
  .line 1145
    invoke-virtual { v4 }, Lcom/google/android/material/navigation/NavigationView;->isStartInsetScrimEnabled()Z
    move-result v0
    if-eqz v0, :L23
    goto :L24
  :L22
    invoke-virtual { v4 }, Lcom/google/android/material/navigation/NavigationView;->isEndInsetScrimEnabled()Z
    move-result v0
    if-eqz v0, :L23
    goto :L24
  :L23
    move v1, v2
  :L24
  .line 1144
    invoke-virtual { v4, v1 }, Lcom/google/android/material/navigation/NavigationView;->setDrawRightInsetForeground(Z)V
  :L25
    return-void
.end method
