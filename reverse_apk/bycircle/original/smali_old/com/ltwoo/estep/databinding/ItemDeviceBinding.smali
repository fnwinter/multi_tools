.class public final Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemDeviceBinding.java"

.field public final constraintLayout2:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final deleteLayout:Landroid/widget/FrameLayout;

.field public final frameLayout3:Landroid/widget/FrameLayout;

.field public final itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final itemDeviceName:Landroid/widget/TextView;

.field public final itemDeviceName2:Landroid/widget/TextView;

.field public final itemDeviceSn:Landroid/widget/TextView;

.field public final linearLayout15:Landroid/widget/LinearLayout;

.field public final llNew:Landroid/widget/LinearLayout;

.field public final llRemark:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final swipeLayout:Lcom/ltwoo/estep/view/SwipeRevealLayout;

.field public final tvNote:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/ltwoo/estep/view/SwipeRevealLayout;Landroid/widget/TextView;)V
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
      "itemDeviceName",
      "itemDeviceName2",
      "itemDeviceSn",
      "linearLayout15",
      "llNew",
      "llRemark",
      "swipeLayout",
      "tvNote"
    }
  .end annotation
  .registers 15
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 73
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 74
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->constraintLayout2:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 75
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->deleteLayout:Landroid/widget/FrameLayout;
  .line 76
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->frameLayout3:Landroid/widget/FrameLayout;
  .line 77
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 78
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 79
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->itemDeviceName:Landroid/widget/TextView;
  .line 80
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->itemDeviceName2:Landroid/widget/TextView;
  .line 81
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->itemDeviceSn:Landroid/widget/TextView;
  .line 82
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->linearLayout15:Landroid/widget/LinearLayout;
  .line 83
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->llNew:Landroid/widget/LinearLayout;
  .line 84
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->llRemark:Landroid/widget/LinearLayout;
  .line 85
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->swipeLayout:Lcom/ltwoo/estep/view/SwipeRevealLayout;
  .line 86
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->tvNote:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 19
    move-object/from16 v0, p0
  .line 116
    sget v1, Lcom/ltwoo/estep/R$id;->constraintLayout2:I
  .line 117
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v5, :L0
  .line 122
    sget v1, Lcom/ltwoo/estep/R$id;->delete_layout:I
  .line 123
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/FrameLayout;
    if-eqz v6, :L0
  .line 128
    sget v1, Lcom/ltwoo/estep/R$id;->frameLayout3:I
  .line 129
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/FrameLayout;
    if-eqz v7, :L0
  .line 134
    sget v1, Lcom/ltwoo/estep/R$id;->item_device:I
  .line 135
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v8, :L0
  .line 140
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 141
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 146
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_name:I
  .line 147
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 152
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_name2:I
  .line 153
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 158
    sget v1, Lcom/ltwoo/estep/R$id;->item_device_sn:I
  .line 159
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 164
    sget v1, Lcom/ltwoo/estep/R$id;->linearLayout15:I
  .line 165
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/LinearLayout;
    if-eqz v13, :L0
  .line 170
    sget v1, Lcom/ltwoo/estep/R$id;->ll_new:I
  .line 171
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/LinearLayout;
    if-eqz v14, :L0
  .line 176
    sget v1, Lcom/ltwoo/estep/R$id;->ll_remark:I
  .line 177
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/LinearLayout;
    if-eqz v15, :L0
  .line 182
    sget v1, Lcom/ltwoo/estep/R$id;->swipe_layout:I
  .line 183
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Lcom/ltwoo/estep/view/SwipeRevealLayout;
    if-eqz v16, :L0
  .line 188
    sget v1, Lcom/ltwoo/estep/R$id;->tv_note:I
  .line 189
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 194
    new-instance v1, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
    move-object v4, v0
    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v3, v1
    invoke-direct/range { v3 .. v17 }, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/ltwoo/estep/view/SwipeRevealLayout;Landroid/widget/TextView;)V
    return-object v1
  :L0
  .line 198
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 199
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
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
  .line 97
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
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
  .line 103
    sget v0, Lcom/ltwoo/estep/R$layout;->item_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 105
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 107
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 92
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
