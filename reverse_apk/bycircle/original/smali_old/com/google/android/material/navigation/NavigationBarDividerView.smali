.class public Lcom/google/android/material/navigation/NavigationBarDividerView;
.super Landroid/widget/FrameLayout;
.implements Lcom/google/android/material/navigation/NavigationBarMenuItemView;
.source "NavigationBarDividerView.java"

.field private dividersEnabled:Z

.field private expanded:Z

.field onlyShowWhenExpanded:Z

.method constructor <init>(Landroid/content/Context;)V
  .registers 4
  .line 45
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 46
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    sget v0, Lcom/google/android/material/R$layout;->m3_navigation_menu_divider:I
    const/4 v1, 1
    invoke-virtual { p1, v0, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
  .line 47
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarDividerView;->updateVisibility()V
    return-void
.end method

.method public getItemData()Landroidx/appcompat/view/menu/MenuItemImpl;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public initialize(Landroidx/appcompat/view/menu/MenuItemImpl;I)V
  .registers 3
  .line 52
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarDividerView;->updateVisibility()V
    return-void
.end method

.method public isExpanded()Z
  .registers 2
  .line 97
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->expanded:Z
    return v0
.end method

.method public isOnlyVisibleWhenExpanded()Z
  .registers 2
  .line 108
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->onlyShowWhenExpanded:Z
    return v0
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 122
    invoke-super/range { p0 .. p5 }, Landroid/widget/FrameLayout;->onLayout(ZIIII)V
    return-void
.end method

.method protected onMeasure(II)V
  .registers 3
  .line 127
    invoke-super { p0, p1, p2 }, Landroid/widget/FrameLayout;->onMeasure(II)V
    return-void
.end method

.method public prefersCondensedTitle()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public setCheckable(Z)V
  .registers 2
    return-void
.end method

.method public setChecked(Z)V
  .registers 2
    return-void
.end method

.method public setDividersEnabled(Z)V
  .registers 2
  .line 116
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->dividersEnabled:Z
  .line 117
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarDividerView;->updateVisibility()V
    return-void
.end method

.method public setEnabled(Z)V
  .registers 2
    return-void
.end method

.method public setExpanded(Z)V
  .registers 2
  .line 91
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->expanded:Z
  .line 92
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarDividerView;->updateVisibility()V
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    return-void
.end method

.method public setOnlyShowWhenExpanded(Z)V
  .registers 2
  .line 102
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->onlyShowWhenExpanded:Z
  .line 103
    invoke-virtual { p0 }, Lcom/google/android/material/navigation/NavigationBarDividerView;->updateVisibility()V
    return-void
.end method

.method public setShortcut(ZC)V
  .registers 3
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
  .registers 2
    return-void
.end method

.method public showsIcon()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public updateVisibility()V
  .registers 2
  .line 112
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->dividersEnabled:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->expanded:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->onlyShowWhenExpanded:Z
    if-nez v0, :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/16 v0, 8
  :L2
    invoke-virtual { p0, v0 }, Lcom/google/android/material/navigation/NavigationBarDividerView;->setVisibility(I)V
    return-void
.end method
