.class public final Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Frag2501ShifterBinding.java"

.field public final guideline24:Landroidx/constraintlayout/widget/Guideline;

.field public final guideline25:Landroidx/constraintlayout/widget/Guideline;

.field public final imageView2:Landroid/widget/ImageView;

.field public final imageView5:Landroid/widget/ImageView;

.field public final ivExchange:Landroid/widget/ImageView;

.field public final ivLeft2:Landroid/widget/ImageView;

.field public final ivLeft2501:Landroid/widget/ImageView;

.field public final ivRight2:Landroid/widget/ImageView;

.field public final ivRight2501:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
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
      "guideline24",
      "guideline25",
      "imageView2",
      "imageView5",
      "ivExchange",
      "ivLeft2",
      "ivLeft2501",
      "ivRight2",
      "ivRight2501"
    }
  .end annotation
  .registers 11
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 55
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->guideline24:Landroidx/constraintlayout/widget/Guideline;
  .line 56
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->guideline25:Landroidx/constraintlayout/widget/Guideline;
  .line 57
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->imageView2:Landroid/widget/ImageView;
  .line 58
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->imageView5:Landroid/widget/ImageView;
  .line 59
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivExchange:Landroid/widget/ImageView;
  .line 60
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2:Landroid/widget/ImageView;
  .line 61
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
  .line 62
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2:Landroid/widget/ImageView;
  .line 63
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 14
  .line 93
    sget v0, Lcom/ltwoo/estep/R$id;->guideline24:I
  .line 94
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v4, :L0
  .line 99
    sget v0, Lcom/ltwoo/estep/R$id;->guideline25:I
  .line 100
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v5, :L0
  .line 105
    sget v0, Lcom/ltwoo/estep/R$id;->imageView2:I
  .line 106
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 111
    sget v0, Lcom/ltwoo/estep/R$id;->imageView5:I
  .line 112
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 117
    sget v0, Lcom/ltwoo/estep/R$id;->iv_exchange:I
  .line 118
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 123
    sget v0, Lcom/ltwoo/estep/R$id;->iv_left_2:I
  .line 124
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 129
    sget v0, Lcom/ltwoo/estep/R$id;->iv_left_2501:I
  .line 130
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 135
    sget v0, Lcom/ltwoo/estep/R$id;->iv_right_2:I
  .line 136
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 141
    sget v0, Lcom/ltwoo/estep/R$id;->iv_right_2501:I
  .line 142
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 147
    new-instance v2, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-direct/range { v2 .. v12 }, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    return-object v2
  :L0
  .line 150
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 151
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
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
  .line 74
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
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
  .line 80
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_2501_shifter:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 82
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 84
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 69
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
