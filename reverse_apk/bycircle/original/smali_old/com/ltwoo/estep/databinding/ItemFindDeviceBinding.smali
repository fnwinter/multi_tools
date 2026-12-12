.class public final Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemFindDeviceBinding.java"

.field public final constraintLayout2:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final frameLayout:Landroid/widget/FrameLayout;

.field public final itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final itemDeviceName:Landroid/widget/TextView;

.field public final itemDeviceName2:Landroid/widget/TextView;

.field public final itemDeviceSn:Landroid/widget/TextView;

.field public final ivIsBind:Landroid/widget/ImageView;

.field public final llRemark:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvNote:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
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
      "frameLayout",
      "itemDevice",
      "itemDeviceImg",
      "itemDeviceName",
      "itemDeviceName2",
      "itemDeviceSn",
      "ivIsBind",
      "llRemark",
      "tvNote"
    }
  .end annotation
  .registers 12
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 62
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->constraintLayout2:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 63
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->frameLayout:Landroid/widget/FrameLayout;
  .line 64
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 65
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 66
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName:Landroid/widget/TextView;
  .line 67
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceName2:Landroid/widget/TextView;
  .line 68
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->itemDeviceSn:Landroid/widget/TextView;
  .line 69
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->ivIsBind:Landroid/widget/ImageView;
  .line 70
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->llRemark:Landroid/widget/LinearLayout;
  .line 71
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->tvNote:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->frameLayout:I
  .line 108
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/FrameLayout;
    if-eqz v5, :L0
  .line 113
    move-object v6, p0
    check-cast v6, Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 115
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 116
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 121
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_name:I
  .line 122
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 127
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_name2:I
  .line 128
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 133
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_sn:I
  .line 134
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 139
    sget v0, Lcom/ltwoo/estep/R$id;->iv_isBind:I
  .line 140
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 145
    sget v0, Lcom/ltwoo/estep/R$id;->ll_remark:I
  .line 146
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/LinearLayout;
    if-eqz v12, :L0
  .line 151
    sget v0, Lcom/ltwoo/estep/R$id;->tv_note:I
  .line 152
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 157
    new-instance p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
    move-object v2, p0
    move-object v3, v6
    invoke-direct/range { v2 .. v13 }, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    return-object p0
  :L0
  .line 161
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 162
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->item_find_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 90
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 92
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 77
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemFindDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
