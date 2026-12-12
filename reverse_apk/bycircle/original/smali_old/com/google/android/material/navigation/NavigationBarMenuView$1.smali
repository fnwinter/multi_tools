.class Lcom/google/android/material/navigation/NavigationBarMenuView$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "NavigationBarMenuView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/navigation/NavigationBarMenuView;-><init>(Landroid/content/Context;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/navigation/NavigationBarMenuView;

.method constructor <init>(Lcom/google/android/material/navigation/NavigationBarMenuView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 163
    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView$1;->this$0:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .registers 5
  .line 166
    check-cast p1, Lcom/google/android/material/navigation/NavigationBarItemView;
  .line 167
    invoke-virtual { p1 }, Lcom/google/android/material/navigation/NavigationBarItemView;->getItemData()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object p1
  .line 168
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView$1;->this$0:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-static { v0 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->access$100(Lcom/google/android/material/navigation/NavigationBarMenuView;)Lcom/google/android/material/navigation/NavigationBarMenuBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView$1;->this$0:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-static { v1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->access$000(Lcom/google/android/material/navigation/NavigationBarMenuView;)Lcom/google/android/material/navigation/NavigationBarPresenter;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, p1, v1, v2 }, Lcom/google/android/material/navigation/NavigationBarMenuBuilder;->performItemAction(Landroid/view/MenuItem;Landroidx/appcompat/view/menu/MenuPresenter;I)Z
    move-result v0
    if-eqz p1, :L1
  .line 169
    invoke-interface { p1 }, Landroid/view/MenuItem;->isCheckable()Z
    move-result v1
    if-eqz v1, :L1
    if-eqz v0, :L0
    invoke-interface { p1 }, Landroid/view/MenuItem;->isChecked()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 172
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView$1;->this$0:Lcom/google/android/material/navigation/NavigationBarMenuView;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;->setCheckedItem(Landroid/view/MenuItem;)V
  :L1
    return-void
.end method
