.class public final Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Frag2202ShifterBinding.java"

.field public final guideline24:Landroidx/constraintlayout/widget/Guideline;

.field public final guideline25:Landroidx/constraintlayout/widget/Guideline;

.field public final iv2601Anim:Landroid/widget/ImageView;

.field public final ivArrow1:Landroid/widget/ImageView;

.field public final ivArrow2:Landroid/widget/ImageView;

.field public final ivExchange:Landroid/widget/ImageView;

.field public final ivShifter:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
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
      "guideline24",
      "guideline25",
      "iv2601Anim",
      "ivArrow1",
      "ivArrow2",
      "ivExchange",
      "ivShifter"
    }
  .end annotation
  .registers 9
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 47
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 48
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->guideline24:Landroidx/constraintlayout/widget/Guideline;
  .line 49
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->guideline25:Landroidx/constraintlayout/widget/Guideline;
  .line 50
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->iv2601Anim:Landroid/widget/ImageView;
  .line 51
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->ivArrow1:Landroid/widget/ImageView;
  .line 52
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->ivArrow2:Landroid/widget/ImageView;
  .line 53
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->ivExchange:Landroid/widget/ImageView;
  .line 54
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->ivShifter:Landroid/widget/ImageView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 12
  .line 84
    sget v0, Lcom/ltwoo/estep/R$id;->guideline24:I
  .line 85
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v4, :L0
  .line 90
    sget v0, Lcom/ltwoo/estep/R$id;->guideline25:I
  .line 91
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v5, :L0
  .line 96
    sget v0, Lcom/ltwoo/estep/R$id;->iv_2601_anim:I
  .line 97
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 102
    sget v0, Lcom/ltwoo/estep/R$id;->iv_arrow_1:I
  .line 103
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 108
    sget v0, Lcom/ltwoo/estep/R$id;->iv_arrow_2:I
  .line 109
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 114
    sget v0, Lcom/ltwoo/estep/R$id;->iv_exchange:I
  .line 115
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 120
    sget v0, Lcom/ltwoo/estep/R$id;->iv_shifter:I
  .line 121
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 126
    new-instance v0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v10 }, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    return-object v0
  :L0
  .line 129
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 130
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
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
  .line 65
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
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
  .line 71
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_2202_shifter:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 73
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 75
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Frag2202ShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
