.class Lcom/google/android/material/internal/NavigationMenuPresenter$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "NavigationMenuPresenter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/internal/NavigationMenuPresenter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;

.method constructor <init>(Lcom/google/android/material/internal/NavigationMenuPresenter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 520
    iput-object p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 6
  .line 524
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuItemView;
  .line 525
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/internal/NavigationMenuPresenter;->setUpdateSuspended(Z)V
  .line 526
    invoke-virtual { p1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->getItemData()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object p1
  .line 527
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->menu:Landroidx/appcompat/view/menu/MenuBuilder;
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    const/4 v3, 0
    invoke-virtual { v0, p1, v2, v3 }, Landroidx/appcompat/view/menu/MenuBuilder;->performItemAction(Landroid/view/MenuItem;Landroidx/appcompat/view/menu/MenuPresenter;I)Z
    move-result v0
    if-eqz p1, :L0
  .line 529
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isCheckable()Z
    move-result v2
    if-eqz v2, :L0
    if-eqz v0, :L0
  .line 530
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->adapter:Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->setCheckedItem(Landroidx/appcompat/view/menu/MenuItemImpl;)V
    goto :L1
  :L0
    move v1, v3
  :L1
  .line 533
    iget-object p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    invoke-virtual { p1, v3 }, Lcom/google/android/material/internal/NavigationMenuPresenter;->setUpdateSuspended(Z)V
    if-eqz v1, :L2
  .line 535
    iget-object p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$1;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    invoke-virtual { p1, v3 }, Lcom/google/android/material/internal/NavigationMenuPresenter;->updateMenuView(Z)V
  :L2
    return-void
.end method
