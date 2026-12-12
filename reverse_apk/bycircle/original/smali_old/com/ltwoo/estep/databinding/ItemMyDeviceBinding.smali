.class public final Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemMyDeviceBinding.java"

.field public final constraintLayout2:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final deleteLayout:Landroid/widget/FrameLayout;

.field public final frameLayout3:Landroid/widget/FrameLayout;

.field public final itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final itemDeviceName2:Landroid/widget/TextView;

.field public final itemDevicePwd:Landroid/widget/TextView;

.field public final itemDeviceSn:Landroid/widget/TextView;

.field public final ivEdit:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final swipeLayout:Lcom/ltwoo/estep/view/SwipeRevealLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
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
      0,
      0,
      0
    }
    names = {
      "rootView",
      "constraintLayout2",
      "deleteLayout",
      "frameLayout3",
      "itemDevice",
      "itemDeviceImg",
      "itemDeviceName2",
      "itemDevicePwd",
      "itemDeviceSn",
      "ivEdit",
      "swipeLayout"
    }
  .end annotation
  .registers 12
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 62
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->constraintLayout2:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 63
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->deleteLayout:Landroid/widget/FrameLayout;
  .line 64
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->frameLayout3:Landroid/widget/FrameLayout;
  .line 65
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 66
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 67
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->itemDeviceName2:Landroid/widget/TextView;
  .line 68
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->itemDevicePwd:Landroid/widget/TextView;
  .line 69
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->itemDeviceSn:Landroid/widget/TextView;
  .line 70
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->ivEdit:Landroid/widget/ImageView;
  .line 71
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->swipeLayout:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 15
  .line 101
    sget v0, Lcom/ltwoo/estep/R$id;->constraintLayout2:I
  .line 102
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v4, :L0
  .line 107
    sget v0, Lcom/ltwoo/estep/R$id;->delete_layout:I
  .line 108
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/FrameLayout;
    if-eqz v5, :L0
  .line 113
    sget v0, Lcom/ltwoo/estep/R$id;->frameLayout3:I
  .line 114
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/FrameLayout;
    if-eqz v6, :L0
  .line 119
    sget v0, Lcom/ltwoo/estep/R$id;->item_device:I
  .line 120
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v7, :L0
  .line 125
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 126
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 131
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_name2:I
  .line 132
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 137
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_pwd:I
  .line 138
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 143
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_sn:I
  .line 144
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 149
    sget v0, Lcom/ltwoo/estep/R$id;->iv_edit:I
  .line 150
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 155
    sget v0, Lcom/ltwoo/estep/R$id;->swipe_layout:I
  .line 156
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Lcom/ltwoo/estep/view/SwipeRevealLayout;
    if-eqz v13, :L0
  .line 161
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v13 }, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    return-object v0
  :L0
  .line 165
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 166
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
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
  .line 82
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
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
  .line 88
    sget v0, Lcom/ltwoo/estep/R$layout;->item_my_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 90
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 92
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 77
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemMyDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
