.class public final Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemBicycleDeviceBinding.java"

.field public final deleteLayout:Landroid/widget/FrameLayout;

.field public final itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final itemImg:Landroid/widget/ImageView;

.field public final itemName:Landroid/widget/TextView;

.field public final itemTip:Landroid/widget/TextView;

.field public final ivNew:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final swipeLayout:Lcom/ltwoo/estep/view/SwipeRevealLayout;

.field public final tvVersion:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/SwipeRevealLayout;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "deleteLayout",
      "itemDevice",
      "itemImg",
      "itemName",
      "itemTip",
      "ivNew",
      "swipeLayout",
      "tvVersion"
    }
  .end annotation
  .registers 10
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 55
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->deleteLayout:Landroid/widget/FrameLayout;
  .line 56
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 57
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemImg:Landroid/widget/ImageView;
  .line 58
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemName:Landroid/widget/TextView;
  .line 59
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->itemTip:Landroid/widget/TextView;
  .line 60
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->ivNew:Landroid/widget/ImageView;
  .line 61
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->swipeLayout:Lcom/ltwoo/estep/view/SwipeRevealLayout;
  .line 62
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->tvVersion:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 13
  .line 92
    sget v0, Lcom/ltwoo/estep/R$id;->delete_layout:I
  .line 93
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/FrameLayout;
    if-eqz v4, :L0
  .line 98
    sget v0, Lcom/ltwoo/estep/R$id;->item_device:I
  .line 99
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v5, :L0
  .line 104
    sget v0, Lcom/ltwoo/estep/R$id;->item_img:I
  .line 105
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 110
    sget v0, Lcom/ltwoo/estep/R$id;->item_name:I
  .line 111
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 116
    sget v0, Lcom/ltwoo/estep/R$id;->item_tip:I
  .line 117
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 122
    sget v0, Lcom/ltwoo/estep/R$id;->iv_new:I
  .line 123
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->swipe_layout:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Lcom/ltwoo/estep/view/SwipeRevealLayout;
    if-eqz v10, :L0
  .line 134
    sget v0, Lcom/ltwoo/estep/R$id;->tv_version:I
  .line 135
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 140
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/SwipeRevealLayout;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 143
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 144
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inflater"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 73
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "inflater",
      "parent",
      "attachToParent"
    }
  .end annotation
  .registers 5
  .line 79
    sget v0, Lcom/ltwoo/estep/R$layout;->item_bicycle_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 81
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 83
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 68
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemBicycleDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
