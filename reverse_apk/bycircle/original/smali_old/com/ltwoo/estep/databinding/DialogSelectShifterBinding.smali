.class public final Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogSelectShifterBinding.java"

.field public final dialogImg1:Landroid/widget/ImageView;

.field public final dialogImg2:Landroid/widget/ImageView;

.field public final guideline6:Landroidx/constraintlayout/widget/Guideline;

.field public final ivCancel:Landroid/widget/ImageView;

.field public final ivConfirm:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final textView13:Landroid/widget/TextView;

.field public final tvLeft:Landroid/widget/TextView;

.field public final tvRight:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "dialogImg1",
      "dialogImg2",
      "guideline6",
      "ivCancel",
      "ivConfirm",
      "textView13",
      "tvLeft",
      "tvRight"
    }
  .end annotation
  .registers 10
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 52
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 53
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->dialogImg1:Landroid/widget/ImageView;
  .line 54
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->dialogImg2:Landroid/widget/ImageView;
  .line 55
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->guideline6:Landroidx/constraintlayout/widget/Guideline;
  .line 56
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->ivCancel:Landroid/widget/ImageView;
  .line 57
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->ivConfirm:Landroid/widget/ImageView;
  .line 58
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->textView13:Landroid/widget/TextView;
  .line 59
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->tvLeft:Landroid/widget/TextView;
  .line 60
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->tvRight:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 13
  .line 90
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_img_1:I
  .line 91
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 96
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_img_2:I
  .line 97
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 102
    sget v0, Lcom/ltwoo/estep/R$id;->guideline6:I
  .line 103
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v6, :L0
  .line 108
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
  .line 109
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/ImageView;
    if-eqz v7, :L0
  .line 114
    sget v0, Lcom/ltwoo/estep/R$id;->iv_confirm:I
  .line 115
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/ImageView;
    if-eqz v8, :L0
  .line 120
    sget v0, Lcom/ltwoo/estep/R$id;->textView13:I
  .line 121
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 126
    sget v0, Lcom/ltwoo/estep/R$id;->tv_left:I
  .line 127
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 132
    sget v0, Lcom/ltwoo/estep/R$id;->tv_right:I
  .line 133
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 138
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v11 }, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 141
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 142
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_select_shifter:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 79
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 81
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 66
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogSelectShifterBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
