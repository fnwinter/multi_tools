.class public final Lcom/ltwoo/estep/databinding/FragDeviceBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragDeviceBinding.java"

.field public final cardView2:Landroidx/cardview/widget/CardView;

.field public final fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final include9:Lcom/ltwoo/estep/databinding/MainTopBarBinding;

.field public final ivAddDevice:Landroid/widget/ImageView;

.field public final ivUserImg:Landroid/widget/ImageView;

.field public final llUnLogin:Landroid/widget/LinearLayout;

.field public final refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final rvDevice:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvUnLogin:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/cardview/widget/CardView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/MainTopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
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
      0
    }
    names = {
      "rootView",
      "cardView2",
      "fragDeviceCl",
      "include9",
      "ivAddDevice",
      "ivUserImg",
      "llUnLogin",
      "refreshLayout",
      "rvDevice",
      "tvUnLogin"
    }
  .end annotation
  .registers 11
  .line 58
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 59
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 60
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->cardView2:Landroidx/cardview/widget/CardView;
  .line 61
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 62
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->include9:Lcom/ltwoo/estep/databinding/MainTopBarBinding;
  .line 63
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivAddDevice:Landroid/widget/ImageView;
  .line 64
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivUserImg:Landroid/widget/ImageView;
  .line 65
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->llUnLogin:Landroid/widget/LinearLayout;
  .line 66
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
  .line 67
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
  .line 68
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 14
  .line 98
    sget v0, Lcom/ltwoo/estep/R$id;->cardView2:I
  .line 99
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/cardview/widget/CardView;
    if-eqz v4, :L0
  .line 104
    move-object v5, p0
    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->include9:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 111
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/MainTopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/MainTopBarBinding;
    move-result-object v6
  .line 113
    sget v0, Lcom/ltwoo/estep/R$id;->iv_add_device:I
  .line 114
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 119
    sget v0, Lcom/ltwoo/estep/R$id;->iv_user_img:I
  .line 120
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 125
    sget v0, Lcom/ltwoo/estep/R$id;->ll_unLogin:I
  .line 126
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/LinearLayout;
    if-eqz v9, :L0
  .line 131
    sget v0, Lcom/ltwoo/estep/R$id;->refreshLayout:I
  .line 132
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    if-eqz v10, :L0
  .line 137
    sget v0, Lcom/ltwoo/estep/R$id;->rv_device:I
  .line 138
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v11, :L0
  .line 143
    sget v0, Lcom/ltwoo/estep/R$id;->tv_unLogin:I
  .line 144
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/TextView;
    if-eqz v12, :L0
  .line 149
    new-instance p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    move-object v2, p0
    move-object v3, v5
    invoke-direct/range { v2 .. v12 }, Lcom/ltwoo/estep/databinding/FragDeviceBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/cardview/widget/CardView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/MainTopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
    return-object p0
  :L0
  .line 152
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 153
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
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
  .line 79
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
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
  .line 85
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_device:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 87
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 89
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 23
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 74
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
