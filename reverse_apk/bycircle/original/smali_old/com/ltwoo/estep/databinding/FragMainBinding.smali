.class public final Lcom/ltwoo/estep/databinding/FragMainBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragMainBinding.java"

.field public final cardView2:Landroidx/cardview/widget/CardView;

.field public final clChoiceBar:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final flMain:Landroid/widget/FrameLayout;

.field public final fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final include:Lcom/ltwoo/estep/databinding/MainTopBarBinding;

.field public final ivClose:Landroid/widget/ImageView;

.field public final ivUserImg:Landroid/widget/ImageView;

.field public final llUnLogin:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvSelectNum:Landroid/widget/TextView;

.field public final tvUnLogin:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/cardview/widget/CardView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/MainTopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      0
    }
    names = {
      "rootView",
      "cardView2",
      "clChoiceBar",
      "dslTabLayout",
      "flMain",
      "fragDeviceCl",
      "include",
      "ivClose",
      "ivUserImg",
      "llUnLogin",
      "tvSelectNum",
      "tvUnLogin"
    }
  .end annotation
  .registers 13
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 66
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->cardView2:Landroidx/cardview/widget/CardView;
  .line 67
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->clChoiceBar:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 68
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 69
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->flMain:Landroid/widget/FrameLayout;
  .line 70
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 71
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->include:Lcom/ltwoo/estep/databinding/MainTopBarBinding;
  .line 72
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->ivClose:Landroid/widget/ImageView;
  .line 73
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->ivUserImg:Landroid/widget/ImageView;
  .line 74
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->llUnLogin:Landroid/widget/LinearLayout;
  .line 75
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->tvSelectNum:Landroid/widget/TextView;
  .line 76
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->tvUnLogin:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragMainBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 16
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->cardView2:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/cardview/widget/CardView;
    if-eqz v4, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->cl_choice_bar:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;
    if-eqz v5, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->dslTabLayout:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v6, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->fl_main:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/FrameLayout;
    if-eqz v7, :L0
  .line 130
    move-object v8, p0
    check-cast v8, Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 132
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 133
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 137
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/MainTopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/MainTopBarBinding;
    move-result-object v9
  .line 139
    sget v0, Lcom/ltwoo/estep/R$id;->iv_close:I
  .line 140
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 145
    sget v0, Lcom/ltwoo/estep/R$id;->iv_user_img:I
  .line 146
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 151
    sget v0, Lcom/ltwoo/estep/R$id;->ll_unLogin:I
  .line 152
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/LinearLayout;
    if-eqz v12, :L0
  .line 157
    sget v0, Lcom/ltwoo/estep/R$id;->tv_selectNum:I
  .line 158
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 163
    sget v0, Lcom/ltwoo/estep/R$id;->tv_unLogin:I
  .line 164
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v14, v1
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 169
    new-instance p0, Lcom/ltwoo/estep/databinding/FragMainBinding;
    move-object v2, p0
    move-object v3, v8
    invoke-direct/range { v2 .. v14 }, Lcom/ltwoo/estep/databinding/FragMainBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/cardview/widget/CardView;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/FrameLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/ltwoo/estep/databinding/MainTopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object p0
  :L0
  .line 173
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 174
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragMainBinding;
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
  .line 87
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragMainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMainBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMainBinding;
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
  .line 93
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_main:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 95
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 97
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragMainBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragMainBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 23
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragMainBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragMainBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
