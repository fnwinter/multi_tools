.class Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "NavigationMenuPresenter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/internal/NavigationMenuPresenter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "NavigationMenuAdapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;",
    ">;"
  }
.end annotation

.field private final static STATE_ACTION_VIEWS:Ljava/lang/String; = "android:menu:action_views"

.field private final static STATE_CHECKED_ITEM:Ljava/lang/String; = "android:menu:checked"

.field private final static VIEW_TYPE_HEADER:I = 3

.field private final static VIEW_TYPE_NORMAL:I = 0

.field private final static VIEW_TYPE_SEPARATOR:I = 2

.field private final static VIEW_TYPE_SUBHEADER:I = 1

.field private checkedItem:Landroidx/appcompat/view/menu/MenuItemImpl;

.field private final items:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuItem;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;

.field private updateSuspended:Z

.method constructor <init>(Lcom/google/android/material/internal/NavigationMenuPresenter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 554
    iput-object p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 550
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
  .line 555
    invoke-direct { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->prepareMenuItems()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;)V
  .registers 1
  .line 540
    invoke-direct { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateAllTextMenuItems()V
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;)V
  .registers 1
  .line 540
    invoke-direct { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateAllSubHeaderMenuItems()V
    return-void
.end method

.method static synthetic access$200(Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;)V
  .registers 1
  .line 540
    invoke-direct { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateAllDividerMenuItems()V
    return-void
.end method

.method static synthetic access$400(Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;I)I
  .registers 2
  .line 540
    invoke-direct { p0, p1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->adjustItemPositionForA11yDelegate(I)I
    move-result p0
    return p0
.end method

.method private adjustItemPositionForA11yDelegate(I)I
  .registers 6
    const/4 v0, 0
    move v1, p1
  :L0
    if-ge v0, p1, :L3
  .line 689
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v2, v2, Lcom/google/android/material/internal/NavigationMenuPresenter;->adapter:Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
    invoke-virtual { v2, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemViewType(I)I
    move-result v2
    const/4 v3, 2
    if-eq v2, v3, :L1
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v2, v2, Lcom/google/android/material/internal/NavigationMenuPresenter;->adapter:Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
  .line 690
    invoke-virtual { v2, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemViewType(I)I
    move-result v2
    const/4 v3, 3
    if-ne v2, v3, :L2
  :L1
    add-int/lit8 v1, v1, -1
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return v1
.end method

.method private appendTransparentIconIfMissing(II)V
  .registers 5
  :L0
    if-ge p1, p2, :L1
  .line 789
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    const/4 v1, 1
  .line 790
    iput-boolean v1, v0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->needsEmptyIcon:Z
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
    return-void
.end method

.method private prepareMenuItems()V
  .registers 16
  .line 719
    iget-boolean v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateSuspended:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
  .line 722
    iput-boolean v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateSuspended:Z
  .line 723
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  .line 724
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    new-instance v2, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuHeaderItem;
    invoke-direct { v2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuHeaderItem;-><init>()V
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 729
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->menu:Landroidx/appcompat/view/menu/MenuBuilder;
    invoke-virtual { v1 }, Landroidx/appcompat/view/menu/MenuBuilder;->getVisibleItems()Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0
    const/4 v3, -1
    move v4, v2
    move v5, v4
    move v6, v5
  :L1
    if-ge v4, v1, :L17
  .line 730
    iget-object v7, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v7, v7, Lcom/google/android/material/internal/NavigationMenuPresenter;->menu:Landroidx/appcompat/view/menu/MenuBuilder;
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuBuilder;->getVisibleItems()Ljava/util/ArrayList;
    move-result-object v7
    invoke-virtual { v7, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Landroidx/appcompat/view/menu/MenuItemImpl;
  .line 731
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isChecked()Z
    move-result v8
    if-eqz v8, :L2
  .line 732
    invoke-virtual { p0, v7 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->setCheckedItem(Landroidx/appcompat/view/menu/MenuItemImpl;)V
  :L2
  .line 734
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isCheckable()Z
    move-result v8
    if-eqz v8, :L3
  .line 735
    invoke-virtual { v7, v2 }, Landroidx/appcompat/view/menu/MenuItemImpl;->setExclusiveCheckable(Z)V
  :L3
  .line 737
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->hasSubMenu()Z
    move-result v8
    if-eqz v8, :L11
  .line 738
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getSubMenu()Landroid/view/SubMenu;
    move-result-object v8
  .line 739
    invoke-interface { v8 }, Landroid/view/SubMenu;->hasVisibleItems()Z
    move-result v9
    if-eqz v9, :L16
    if-eqz v4, :L4
  .line 741
    iget-object v9, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    new-instance v10, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;
    iget-object v11, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v11, v11, Lcom/google/android/material/internal/NavigationMenuPresenter;->paddingSeparator:I
    invoke-direct { v10, v11, v2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;-><init>(II)V
    invoke-virtual { v9, v10 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L4
  .line 743
    iget-object v9, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    new-instance v10, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    invoke-direct { v10, v7 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;-><init>(Landroidx/appcompat/view/menu/MenuItemImpl;)V
    invoke-virtual { v9, v10 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 745
    iget-object v7, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v7 }, Ljava/util/ArrayList;->size()I
    move-result v7
  .line 746
    invoke-interface { v8 }, Landroid/view/SubMenu;->size()I
    move-result v9
    move v10, v2
    move v11, v10
  :L5
    if-ge v10, v9, :L10
  .line 747
    invoke-interface { v8, v10 }, Landroid/view/SubMenu;->getItem(I)Landroid/view/MenuItem;
    move-result-object v12
    check-cast v12, Landroidx/appcompat/view/menu/MenuItemImpl;
  .line 748
    invoke-virtual { v12 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isVisible()Z
    move-result v13
    if-eqz v13, :L9
    if-nez v11, :L6
  .line 749
    invoke-virtual { v12 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v13
    if-eqz v13, :L6
    move v11, v0
  :L6
  .line 752
    invoke-virtual { v12 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isCheckable()Z
    move-result v13
    if-eqz v13, :L7
  .line 753
    invoke-virtual { v12, v2 }, Landroidx/appcompat/view/menu/MenuItemImpl;->setExclusiveCheckable(Z)V
  :L7
  .line 755
    invoke-virtual { v12 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isChecked()Z
    move-result v13
    if-eqz v13, :L8
  .line 756
    invoke-virtual { p0, v12 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->setCheckedItem(Landroidx/appcompat/view/menu/MenuItemImpl;)V
  :L8
  .line 758
    iget-object v13, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    new-instance v14, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    invoke-direct { v14, v12 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;-><init>(Landroidx/appcompat/view/menu/MenuItemImpl;)V
    invoke-virtual { v13, v14 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L9
    add-int/lit8 v10, v10, 1
    goto :L5
  :L10
    if-eqz v11, :L16
  .line 762
    iget-object v8, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v8 }, Ljava/util/ArrayList;->size()I
    move-result v8
    invoke-direct { p0, v7, v8 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->appendTransparentIconIfMissing(II)V
    goto :L16
  :L11
  .line 766
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getGroupId()I
    move-result v8
    if-eq v8, v3, :L14
  .line 768
    iget-object v3, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v6
  .line 769
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    if-eqz v3, :L12
    move v5, v0
    goto :L13
  :L12
    move v5, v2
  :L13
    if-eqz v4, :L15
    add-int/lit8 v6, v6, 1
  .line 772
    iget-object v3, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    new-instance v9, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;
    iget-object v10, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v10, v10, Lcom/google/android/material/internal/NavigationMenuPresenter;->paddingSeparator:I
    iget-object v11, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v11, v11, Lcom/google/android/material/internal/NavigationMenuPresenter;->paddingSeparator:I
    invoke-direct { v9, v10, v11 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;-><init>(II)V
    invoke-virtual { v3, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L15
  :L14
    if-nez v5, :L15
  .line 774
    invoke-virtual { v7 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    if-eqz v3, :L15
  .line 776
    iget-object v3, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-direct { p0, v6, v3 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->appendTransparentIconIfMissing(II)V
    move v5, v0
  :L15
  .line 778
    new-instance v3, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    invoke-direct { v3, v7 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;-><init>(Landroidx/appcompat/view/menu/MenuItemImpl;)V
  .line 779
    iput-boolean v5, v3, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->needsEmptyIcon:Z
  .line 780
    iget-object v7, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v7, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move v3, v8
  :L16
    add-int/lit8 v4, v4, 1
    goto/16 :L1
  :L17
  .line 784
    iput-boolean v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateSuspended:Z
    return-void
.end method

.method private setAccessibilityDelegate(Landroid/view/View;IZ)V
  .registers 5
  .line 666
    new-instance v0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter$1;
    invoke-direct { v0, p0, p2, p3 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter$1;-><init>(Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;IZ)V
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method private updateAllDividerMenuItems()V
  .registers 3
    const/4 v0, 0
  :L0
  .line 911
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 912
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    instance-of v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;
    if-eqz v1, :L1
  .line 913
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->notifyItemChanged(I)V
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method private updateAllSubHeaderMenuItems()V
  .registers 4
    const/4 v0, 0
  :L0
  .line 902
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 903
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    instance-of v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    if-eqz v1, :L1
  .line 904
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemViewType(I)I
    move-result v1
    const/4 v2, 1
    if-ne v1, v2, :L1
  .line 905
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->notifyItemChanged(I)V
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method private updateAllTextMenuItems()V
  .registers 3
    const/4 v0, 0
  :L0
  .line 893
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 894
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    instance-of v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    if-eqz v1, :L1
  .line 895
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemViewType(I)I
    move-result v1
    if-nez v1, :L1
  .line 896
    invoke-virtual { p0, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->notifyItemChanged(I)V
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method public createInstanceState()Landroid/os/Bundle;
  .registers 8
  .line 811
    new-instance v0, Landroid/os/Bundle;
    invoke-direct { v0 }, Landroid/os/Bundle;-><init>()V
  .line 812
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->checkedItem:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v1, :L0
  .line 813
    const-string v2, "android:menu:checked"
    invoke-virtual { v1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I
    move-result v1
    invoke-virtual { v0, v2, v1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  :L0
  .line 816
    new-instance v1, Landroid/util/SparseArray;
    invoke-direct { v1 }, Landroid/util/SparseArray;-><init>()V
  .line 817
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, 0
  :L1
    if-ge v3, v2, :L5
  .line 818
    iget-object v4, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuItem;
  .line 819
    instance-of v5, v4, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    if-eqz v5, :L4
  .line 820
    check-cast v4, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    invoke-virtual { v4 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->getMenuItem()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object v4
    if-eqz v4, :L2
  .line 821
    invoke-virtual { v4 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getActionView()Landroid/view/View;
    move-result-object v5
    goto :L3
  :L2
    const/4 v5, 0
  :L3
    if-eqz v5, :L4
  .line 823
    new-instance v6, Lcom/google/android/material/internal/ParcelableSparseArray;
    invoke-direct { v6 }, Lcom/google/android/material/internal/ParcelableSparseArray;-><init>()V
  .line 824
    invoke-virtual { v5, v6 }, Landroid/view/View;->saveHierarchyState(Landroid/util/SparseArray;)V
  .line 825
    invoke-virtual { v4 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I
    move-result v4
    invoke-virtual { v1, v4, v6 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L4
    add-int/lit8 v3, v3, 1
    goto :L1
  :L5
  .line 829
    const-string v2, "android:menu:action_views"
    invoke-virtual { v0, v2, v1 }, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V
    return-object v0
.end method

.method public getCheckedItem()Landroidx/appcompat/view/menu/MenuItemImpl;
  .registers 2
  .line 806
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->checkedItem:Landroidx/appcompat/view/menu/MenuItemImpl;
    return-object v0
.end method

.method public getItemCount()I
  .registers 2
  .line 565
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getItemId(I)J
  .registers 4
    int-to-long v0, p1
    return-wide v0
.end method

.method public getItemViewType(I)I
  .registers 3
  .line 570
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuItem;
  .line 571
    instance-of v0, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;
    if-eqz v0, :L0
    const/4 p1, 2
    return p1
  :L0
  .line 573
    instance-of v0, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuHeaderItem;
    if-eqz v0, :L1
    const/4 p1, 3
    return p1
  :L1
  .line 575
    instance-of v0, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    if-eqz v0, :L3
  .line 576
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
  .line 577
    invoke-virtual { p1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->getMenuItem()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->hasSubMenu()Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
  :L3
  .line 583
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Unknown item type."
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method getRowCount()I
  .registers 5
    const/4 v0, 0
    move v1, v0
  :L0
  .line 883
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v2, v2, Lcom/google/android/material/internal/NavigationMenuPresenter;->adapter:Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
    invoke-virtual { v2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemCount()I
    move-result v2
    if-ge v0, v2, :L3
  .line 884
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v2, v2, Lcom/google/android/material/internal/NavigationMenuPresenter;->adapter:Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;
    invoke-virtual { v2, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemViewType(I)I
    move-result v2
    if-eqz v2, :L1
    const/4 v3, 1
    if-ne v2, v3, :L2
  :L1
    add-int/lit8 v1, v1, 1
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return v1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 540
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->onBindViewHolder(Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;I)V
    return-void
.end method

.method public onBindViewHolder(Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;I)V
  .registers 8
  .line 604
    invoke-virtual { p0, p2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->getItemViewType(I)I
    move-result v0
    if-eqz v0, :L3
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
    goto/16 :L9
  :L0
  .line 654
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;
  .line 655
    iget-object p1, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;->itemView:Landroid/view/View;
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->dividerInsetStart:I
  .line 657
    invoke-virtual { p2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;->getPaddingTop()I
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v2, v2, Lcom/google/android/material/internal/NavigationMenuPresenter;->dividerInsetEnd:I
  .line 659
    invoke-virtual { p2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;->getPaddingBottom()I
    move-result p2
  .line 655
    invoke-virtual { p1, v0, v1, v2, p2 }, Landroid/view/View;->setPaddingRelative(IIII)V
    goto/16 :L9
  :L1
  .line 636
    iget-object p1, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;->itemView:Landroid/view/View;
    check-cast p1, Landroid/widget/TextView;
  .line 637
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
  .line 638
    invoke-virtual { v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->getMenuItem()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getTitle()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 639
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->subheaderTextAppearance:I
    invoke-static { p1, v0 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  .line 640
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->subheaderInsetStart:I
  .line 642
    invoke-virtual { p1 }, Landroid/widget/TextView;->getPaddingTop()I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v3, v3, Lcom/google/android/material/internal/NavigationMenuPresenter;->subheaderInsetEnd:I
  .line 644
    invoke-virtual { p1 }, Landroid/widget/TextView;->getPaddingBottom()I
    move-result v4
  .line 640
    invoke-virtual { p1, v0, v2, v3, v4 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
  .line 646
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->subheaderColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L2
  .line 647
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->subheaderColor:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L2
  .line 649
    invoke-direct { p0, p1, p2, v1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->setAccessibilityDelegate(Landroid/view/View;IZ)V
    goto/16 :L9
  :L3
  .line 607
    iget-object p1, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;->itemView:Landroid/view/View;
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuItemView;
  .line 608
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->iconTintList:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setIconTintList(Landroid/content/res/ColorStateList;)V
  .line 609
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->textAppearance:I
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setTextAppearance(I)V
  .line 610
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->textColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L4
  .line 611
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->textColor:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L4
  .line 614
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemBackground:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemBackground:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L6
  :L5
    const/4 v0, 0
  :L6
  .line 613
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 615
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemForeground:Landroid/graphics/drawable/RippleDrawable;
    if-eqz v0, :L7
  .line 616
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemForeground:Landroid/graphics/drawable/RippleDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/RippleDrawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setForeground(Landroid/graphics/drawable/Drawable;)V
  :L7
  .line 618
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
  .line 619
    iget-boolean v1, v0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->needsEmptyIcon:Z
    invoke-virtual { p1, v1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setNeedsEmptyIcon(Z)V
  .line 620
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemHorizontalPadding:I
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v2, v2, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemVerticalPadding:I
    iget-object v3, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v3, v3, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemHorizontalPadding:I
    iget-object v4, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v4, v4, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemVerticalPadding:I
    invoke-virtual { p1, v1, v2, v3, v4 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setPadding(IIII)V
  .line 625
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemIconPadding:I
    invoke-virtual { p1, v1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setIconPadding(I)V
  .line 626
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-boolean v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->hasCustomItemIconSize:Z
    if-eqz v1, :L8
  .line 627
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->itemIconSize:I
    invoke-virtual { p1, v1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setIconSize(I)V
  :L8
  .line 629
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    invoke-static { v1 }, Lcom/google/android/material/internal/NavigationMenuPresenter;->access$300(Lcom/google/android/material/internal/NavigationMenuPresenter;)I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->setMaxLines(I)V
  .line 630
    invoke-virtual { v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->getMenuItem()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-boolean v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->textAppearanceActiveBoldEnabled:Z
    invoke-virtual { p1, v0, v1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->initialize(Landroidx/appcompat/view/menu/MenuItemImpl;Z)V
    const/4 v0, 0
  .line 631
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->setAccessibilityDelegate(Landroid/view/View;IZ)V
  :L9
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 540
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;
  .registers 5
    if-eqz p2, :L3
    const/4 v0, 1
    if-eq p2, v0, :L2
    const/4 v0, 2
    if-eq p2, v0, :L1
    const/4 p1, 3
    if-eq p2, p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 597
    new-instance p1, Lcom/google/android/material/internal/NavigationMenuPresenter$HeaderViewHolder;
    iget-object p2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object p2, p2, Lcom/google/android/material/internal/NavigationMenuPresenter;->headerLayout:Landroid/widget/LinearLayout;
    invoke-direct { p1, p2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$HeaderViewHolder;-><init>(Landroid/view/View;)V
    return-object p1
  :L1
  .line 595
    new-instance p2, Lcom/google/android/material/internal/NavigationMenuPresenter$SeparatorViewHolder;
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->layoutInflater:Landroid/view/LayoutInflater;
    invoke-direct { p2, v0, p1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$SeparatorViewHolder;-><init>(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)V
    return-object p2
  :L2
  .line 593
    new-instance p2, Lcom/google/android/material/internal/NavigationMenuPresenter$SubheaderViewHolder;
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->layoutInflater:Landroid/view/LayoutInflater;
    invoke-direct { p2, v0, p1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$SubheaderViewHolder;-><init>(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)V
    return-object p2
  :L3
  .line 591
    new-instance p2, Lcom/google/android/material/internal/NavigationMenuPresenter$NormalViewHolder;
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v0, v0, Lcom/google/android/material/internal/NavigationMenuPresenter;->layoutInflater:Landroid/view/LayoutInflater;
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->this$0:Lcom/google/android/material/internal/NavigationMenuPresenter;
    iget-object v1, v1, Lcom/google/android/material/internal/NavigationMenuPresenter;->onClickListener:Landroid/view/View$OnClickListener;
    invoke-direct { p2, v0, p1, v1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NormalViewHolder;-><init>(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/view/View$OnClickListener;)V
    return-object p2
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 540
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->onViewRecycled(Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;)V
    return-void
.end method

.method public onViewRecycled(Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;)V
  .registers 3
  .line 699
    instance-of v0, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$NormalViewHolder;
    if-eqz v0, :L0
  .line 700
    iget-object p1, p1, Lcom/google/android/material/internal/NavigationMenuPresenter$ViewHolder;->itemView:Landroid/view/View;
    check-cast p1, Lcom/google/android/material/internal/NavigationMenuItemView;
    invoke-virtual { p1 }, Lcom/google/android/material/internal/NavigationMenuItemView;->recycle()V
  :L0
    return-void
.end method

.method public restoreInstanceState(Landroid/os/Bundle;)V
  .registers 8
  .line 834
    const-string v0, "android:menu:checked"
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-eqz v0, :L3
    const/4 v2, 1
  .line 836
    iput-boolean v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateSuspended:Z
  .line 837
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    move v3, v1
  :L0
    if-ge v3, v2, :L2
  .line 838
    iget-object v4, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuItem;
  .line 839
    instance-of v5, v4, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    if-eqz v5, :L1
  .line 840
    check-cast v4, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    invoke-virtual { v4 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->getMenuItem()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object v4
    if-eqz v4, :L1
  .line 841
    invoke-virtual { v4 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I
    move-result v5
    if-ne v5, v0, :L1
  .line 842
    invoke-virtual { p0, v4 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->setCheckedItem(Landroidx/appcompat/view/menu/MenuItemImpl;)V
    goto :L2
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
  .line 847
    iput-boolean v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateSuspended:Z
  .line 848
    invoke-direct { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->prepareMenuItems()V
  :L3
  .line 851
    const-string v0, "android:menu:action_views"
  .line 852
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;
    move-result-object p1
    if-eqz p1, :L10
  .line 854
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L4
    if-ge v1, v0, :L10
  .line 855
    iget-object v2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuItem;
  .line 856
    instance-of v3, v2, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    if-nez v3, :L5
    goto :L9
  :L5
  .line 859
    check-cast v2, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;
    invoke-virtual { v2 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuTextItem;->getMenuItem()Landroidx/appcompat/view/menu/MenuItemImpl;
    move-result-object v2
    if-nez v2, :L6
    goto :L9
  :L6
  .line 863
    invoke-virtual { v2 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getActionView()Landroid/view/View;
    move-result-object v3
    if-nez v3, :L7
    goto :L9
  :L7
  .line 867
    invoke-virtual { v2 }, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I
    move-result v2
    invoke-virtual { p1, v2 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/internal/ParcelableSparseArray;
    if-nez v2, :L8
    goto :L9
  :L8
  .line 871
    invoke-virtual { v3, v2 }, Landroid/view/View;->restoreHierarchyState(Landroid/util/SparseArray;)V
  :L9
    add-int/lit8 v1, v1, 1
    goto :L4
  :L10
    return-void
.end method

.method public setCheckedItem(Landroidx/appcompat/view/menu/MenuItemImpl;)V
  .registers 4
  .line 795
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->checkedItem:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eq v0, p1, :L2
    invoke-virtual { p1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->isCheckable()Z
    move-result v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 798
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->checkedItem:Landroidx/appcompat/view/menu/MenuItemImpl;
    if-eqz v0, :L1
    const/4 v1, 0
  .line 799
    invoke-virtual { v0, v1 }, Landroidx/appcompat/view/menu/MenuItemImpl;->setChecked(Z)Landroid/view/MenuItem;
  :L1
  .line 801
    iput-object p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->checkedItem:Landroidx/appcompat/view/menu/MenuItemImpl;
    const/4 v0, 1
  .line 802
    invoke-virtual { p1, v0 }, Landroidx/appcompat/view/menu/MenuItemImpl;->setChecked(Z)Landroid/view/MenuItem;
  :L2
    return-void
.end method

.method public setUpdateSuspended(Z)V
  .registers 2
  .line 877
    iput-boolean p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->updateSuspended:Z
    return-void
.end method

.method public update()V
  .registers 3
  .line 705
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  .line 706
    invoke-direct { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->prepareMenuItems()V
  .line 707
    invoke-virtual { p0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->notifyDataSetChanged()V
  .line 709
    iget-object v1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ne v0, v1, :L0
  .line 710
    iget-object v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->items:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuAdapter;->notifyItemRangeChanged(II)V
  :L0
    return-void
.end method
