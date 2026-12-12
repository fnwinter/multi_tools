.class public final Lcom/ltwoo/estep/databinding/ActAboutBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActAboutBinding.java"

.field public final imageView6:Landroid/widget/ImageView;

.field public final include7:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final llPolicy:Landroid/widget/LinearLayout;

.field public final llVersion:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final tvVersion:Landroid/widget/TextView;

.field public final view:Landroid/view/View;

.field public final view2:Landroid/view/View;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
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
      "imageView6",
      "include7",
      "llPolicy",
      "llVersion",
      "tvVersion",
      "view",
      "view2"
    }
  .end annotation
  .registers 9
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 49
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 50
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->imageView6:Landroid/widget/ImageView;
  .line 51
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->include7:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 52
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->llPolicy:Landroid/widget/LinearLayout;
  .line 53
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->llVersion:Landroid/widget/LinearLayout;
  .line 54
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->tvVersion:Landroid/widget/TextView;
  .line 55
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->view:Landroid/view/View;
  .line 56
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->view2:Landroid/view/View;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActAboutBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 12
  .line 86
    sget v0, Lcom/ltwoo/estep/R$id;->imageView6:I
  .line 87
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 92
    sget v0, Lcom/ltwoo/estep/R$id;->include7:I
  .line 93
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 97
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v5
  .line 99
    sget v0, Lcom/ltwoo/estep/R$id;->ll_policy:I
  .line 100
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/LinearLayout;
    if-eqz v6, :L0
  .line 105
    sget v0, Lcom/ltwoo/estep/R$id;->ll_version:I
  .line 106
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/LinearLayout;
    if-eqz v7, :L0
  .line 111
    sget v0, Lcom/ltwoo/estep/R$id;->tv_version:I
  .line 112
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 117
    sget v0, Lcom/ltwoo/estep/R$id;->view:I
  .line 118
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v9
    if-eqz v9, :L0
  .line 123
    sget v0, Lcom/ltwoo/estep/R$id;->view2:I
  .line 124
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v10
    if-eqz v10, :L0
  .line 129
    new-instance v0, Lcom/ltwoo/estep/databinding/ActAboutBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v10 }, Lcom/ltwoo/estep/databinding/ActAboutBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V
    return-object v0
  :L0
  .line 132
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 133
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActAboutBinding;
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
  .line 67
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActAboutBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActAboutBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActAboutBinding;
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
  .line 73
    sget v0, Lcom/ltwoo/estep/R$layout;->act_about:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 75
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 77
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActAboutBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActAboutBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActAboutBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActAboutBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
