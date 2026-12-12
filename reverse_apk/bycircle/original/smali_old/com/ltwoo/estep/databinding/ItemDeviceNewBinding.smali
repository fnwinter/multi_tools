.class public final Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemDeviceNewBinding.java"

.field public final itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final itemDeviceName:Landroid/widget/TextView;

.field public final itemDeviceSn:Landroid/widget/TextView;

.field public final ivCheck:Landroid/widget/ImageView;

.field public final ivNew:Landroid/widget/ImageView;

.field public final linearLayout15:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvVersion:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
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
      "itemDevice",
      "itemDeviceImg",
      "itemDeviceName",
      "itemDeviceSn",
      "ivCheck",
      "ivNew",
      "linearLayout15",
      "tvVersion"
    }
  .end annotation
  .registers 10
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 52
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 53
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->itemDevice:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 54
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 55
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->itemDeviceName:Landroid/widget/TextView;
  .line 56
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->itemDeviceSn:Landroid/widget/TextView;
  .line 57
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->ivCheck:Landroid/widget/ImageView;
  .line 58
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->ivNew:Landroid/widget/ImageView;
  .line 59
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->linearLayout15:Landroid/widget/LinearLayout;
  .line 60
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->tvVersion:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 11
  .line 90
    move-object v2, p0
    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 92
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 93
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v3, v1
    check-cast v3, Landroid/widget/ImageView;
    if-eqz v3, :L0
  .line 98
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_name:I
  .line 99
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 104
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_sn:I
  .line 105
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 110
    sget v0, Lcom/ltwoo/estep/R$id;->iv_check:I
  .line 111
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 116
    sget v0, Lcom/ltwoo/estep/R$id;->iv_new:I
  .line 117
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 122
    sget v0, Lcom/ltwoo/estep/R$id;->linearLayout15:I
  .line 123
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/LinearLayout;
    if-eqz v8, :L0
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->tv_version:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 134
    new-instance p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
    move-object v0, p0
    move-object v1, v2
    invoke-direct/range { v0 .. v9 }, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    return-object p0
  :L0
  .line 137
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 138
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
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
  .line 71
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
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
  .line 77
    sget v0, Lcom/ltwoo/estep/R$layout;->item_device_new:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 79
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 81
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 66
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemDeviceNewBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
