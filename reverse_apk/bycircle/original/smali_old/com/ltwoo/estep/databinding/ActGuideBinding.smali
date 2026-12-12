.class public final Lcom/ltwoo/estep/databinding/ActGuideBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActGuideBinding.java"

.field public final imageView10:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvGoLogin:Landroid/widget/TextView;

.field public final tvLang:Landroid/widget/TextView;

.field public final videoView:Lcom/ltwoo/estep/view/JzvdStdAssert;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/JzvdStdAssert;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "imageView10",
      "tvGoLogin",
      "tvLang",
      "videoView"
    }
  .end annotation
  .registers 6
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 39
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->imageView10:Landroid/widget/ImageView;
  .line 40
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->tvGoLogin:Landroid/widget/TextView;
  .line 41
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->tvLang:Landroid/widget/TextView;
  .line 42
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->videoView:Lcom/ltwoo/estep/view/JzvdStdAssert;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActGuideBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 72
    sget v0, Lcom/ltwoo/estep/R$id;->imageView10:I
  .line 73
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 78
    sget v0, Lcom/ltwoo/estep/R$id;->tv_goLogin:I
  .line 79
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 84
    sget v0, Lcom/ltwoo/estep/R$id;->tv_lang:I
  .line 85
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 90
    sget v0, Lcom/ltwoo/estep/R$id;->videoView:I
  .line 91
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Lcom/ltwoo/estep/view/JzvdStdAssert;
    if-eqz v7, :L0
  .line 96
    new-instance v0, Lcom/ltwoo/estep/databinding/ActGuideBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/ActGuideBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/ltwoo/estep/view/JzvdStdAssert;)V
    return-object v0
  :L0
  .line 99
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 100
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActGuideBinding;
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
  .line 53
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActGuideBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActGuideBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActGuideBinding;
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
  .line 59
    sget v0, Lcom/ltwoo/estep/R$layout;->act_guide:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 61
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 63
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActGuideBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActGuideBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActGuideBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActGuideBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
