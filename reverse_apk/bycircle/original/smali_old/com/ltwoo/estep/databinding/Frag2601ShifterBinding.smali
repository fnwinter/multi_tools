.class public final Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Frag2601ShifterBinding.java"

.field public final guideline17:Landroidx/constraintlayout/widget/Guideline;

.field public final guideline18:Landroidx/constraintlayout/widget/Guideline;

.field public final guideline24:Landroidx/constraintlayout/widget/Guideline;

.field public final guideline25:Landroidx/constraintlayout/widget/Guideline;

.field public final imageView2:Landroid/widget/ImageView;

.field public final iv2601Anim:Landroid/widget/ImageView;

.field public final iv2601ShifterDown:Landroid/widget/ImageView;

.field public final iv2601ShifterUp:Landroid/widget/ImageView;

.field public final ivExchange:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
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
      "guideline17",
      "guideline18",
      "guideline24",
      "guideline25",
      "imageView2",
      "iv2601Anim",
      "iv2601ShifterDown",
      "iv2601ShifterUp",
      "ivExchange"
    }
  .end annotation
  .registers 11
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 56
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->guideline17:Landroidx/constraintlayout/widget/Guideline;
  .line 57
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->guideline18:Landroidx/constraintlayout/widget/Guideline;
  .line 58
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->guideline24:Landroidx/constraintlayout/widget/Guideline;
  .line 59
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->guideline25:Landroidx/constraintlayout/widget/Guideline;
  .line 60
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->imageView2:Landroid/widget/ImageView;
  .line 61
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601Anim:Landroid/widget/ImageView;
  .line 62
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
  .line 63
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
  .line 64
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->ivExchange:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 14
  .line 94
    sget v0, Lcom/ltwoo/estep/R$id;->guideline17:I
  .line 95
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v4, :L0
  .line 100
    sget v0, Lcom/ltwoo/estep/R$id;->guideline18:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v5, :L0
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->guideline24:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v6, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->guideline25:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v7, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->imageView2:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->iv_2601_anim:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 130
    sget v0, Lcom/ltwoo/estep/R$id;->iv_2601_shifter_down:I
  .line 131
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->iv_2601_shifter_up:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->iv_exchange:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 148
    new-instance v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v12 }, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    return-object v0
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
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
  .line 75
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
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
  .line 81
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_2601_shifter:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 83
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 85
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
