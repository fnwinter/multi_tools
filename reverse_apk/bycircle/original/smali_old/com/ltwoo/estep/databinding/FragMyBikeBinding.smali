.class public final Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragMyBikeBinding.java"

.field public final clGroup:Landroidx/constraintlayout/widget/Group;

.field public final ivBike:Landroid/widget/ImageView;

.field public final ivDel:Landroid/widget/ImageView;

.field public final ivEdit:Landroid/widget/ImageView;

.field public final ivMore:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final textView36:Landroid/widget/TextView;

.field public final tvBikeName:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Group;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "clGroup",
      "ivBike",
      "ivDel",
      "ivEdit",
      "ivMore",
      "tabLayout",
      "textView36",
      "tvBikeName"
    }
  .end annotation
  .registers 10
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 53
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 54
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->clGroup:Landroidx/constraintlayout/widget/Group;
  .line 55
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivBike:Landroid/widget/ImageView;
  .line 56
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivDel:Landroid/widget/ImageView;
  .line 57
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivEdit:Landroid/widget/ImageView;
  .line 58
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivMore:Landroid/widget/ImageView;
  .line 59
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 60
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->textView36:Landroid/widget/TextView;
  .line 61
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tvBikeName:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 13
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->cl_group:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/Group;
    if-eqz v4, :L0
  .line 97
    sget v0, Lcom/ltwoo/estep/R$id;->iv_bike:I
  .line 98
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 103
    sget v0, Lcom/ltwoo/estep/R$id;->iv_del:I
  .line 104
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 109
    sget v0, Lcom/ltwoo/estep/R$id;->iv_edit:I
  .line 110
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 115
    sget v0, Lcom/ltwoo/estep/R$id;->iv_more:I
  .line 116
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 121
    sget v0, Lcom/ltwoo/estep/R$id;->tabLayout:I
  .line 122
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v9, :L0
  .line 127
    sget v0, Lcom/ltwoo/estep/R$id;->textView36:I
  .line 128
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 133
    sget v0, Lcom/ltwoo/estep/R$id;->tv_bike_name:I
  .line 134
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 139
    new-instance v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Group;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 142
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 143
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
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
  .line 72
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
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
  .line 78
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_my_bike:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 80
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 82
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
