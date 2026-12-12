.class public Lcom/google/android/material/navigation/NavigationBarPresenter;
.super Ljava/lang/Object;
.implements Landroidx/appcompat/view/menu/MenuPresenter;
.source "NavigationBarPresenter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;
  }
.end annotation

.field private id:I

.field private menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;

.field private updateSuspended:Z

.method public constructor <init>()V
  .registers 2
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 46
    iput-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateSuspended:Z
    return-void
.end method

.method public collapseItemActionView(Landroidx/appcompat/view/menu/MenuBuilder;Landroidx/appcompat/view/menu/MenuItemImpl;)Z
  .registers 3
    const/4 p1, 0
    return p1
.end method

.method public expandItemActionView(Landroidx/appcompat/view/menu/MenuBuilder;Landroidx/appcompat/view/menu/MenuItemImpl;)Z
  .registers 3
    const/4 p1, 0
    return p1
.end method

.method public flagActionItems()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getId()I
  .registers 2
  .line 108
    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->id:I
    return v0
.end method

.method public getMenuView(Landroid/view/ViewGroup;)Landroidx/appcompat/view/menu/MenuView;
  .registers 2
  .line 61
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    return-object p1
.end method

.method public initForMenu(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;)V
  .registers 3
  .line 55
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->initialize(Landroidx/appcompat/view/menu/MenuBuilder;)V
    return-void
.end method

.method public onCloseMenu(Landroidx/appcompat/view/menu/MenuBuilder;Z)V
  .registers 3
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 4
  .line 123
    instance-of v0, p1, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;
    if-eqz v0, :L0
  .line 124
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    check-cast p1, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;
    iget v1, p1, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;->selectedItemId:I
    invoke-virtual { v0, v1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->tryRestoreSelectedItemId(I)V
  .line 125
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
  .line 127
    invoke-virtual { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object p1, p1, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;->badgeSavedStates:Lcom/google/android/material/internal/ParcelableSparseArray;
  .line 126
    invoke-static { v0, p1 }, Lcom/google/android/material/badge/BadgeUtils;->createBadgeDrawablesFromSavedStates(Landroid/content/Context;Lcom/google/android/material/internal/ParcelableSparseArray;)Landroid/util/SparseArray;
    move-result-object p1
  .line 128
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->restoreBadgeDrawables(Landroid/util/SparseArray;)V
  :L0
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 114
    new-instance v0, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;
    invoke-direct { v0 }, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;-><init>()V
  .line 115
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getSelectedItemId()I
    move-result v1
    iput v1, v0, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;->selectedItemId:I
  .line 116
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
  .line 117
    invoke-virtual { v1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->getBadgeDrawables()Landroid/util/SparseArray;
    move-result-object v1
    invoke-static { v1 }, Lcom/google/android/material/badge/BadgeUtils;->createParcelableBadgeStates(Landroid/util/SparseArray;)Lcom/google/android/material/internal/ParcelableSparseArray;
    move-result-object v1
    iput-object v1, v0, Lcom/google/android/material/navigation/NavigationBarPresenter$SavedState;->badgeSavedStates:Lcom/google/android/material/internal/ParcelableSparseArray;
    return-object v0
.end method

.method public onSubMenuSelected(Landroidx/appcompat/view/menu/SubMenuBuilder;)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public setCallback(Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V
  .registers 2
    return-void
.end method

.method public setId(I)V
  .registers 2
  .line 103
    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->id:I
    return-void
.end method

.method public setMenuView(Lcom/google/android/material/navigation/NavigationBarMenuView;)V
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    return-void
.end method

.method public setUpdateSuspended(Z)V
  .registers 2
  .line 133
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateSuspended:Z
    return-void
.end method

.method public updateMenuView(Z)V
  .registers 3
  .line 66
    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->updateSuspended:Z
    if-eqz v0, :L0
    return-void
  :L0
    if-eqz p1, :L1
  .line 70
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->buildMenuView()V
    goto :L2
  :L1
  .line 72
    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarPresenter;->menuView:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->updateMenuView()V
  :L2
    return-void
.end method
