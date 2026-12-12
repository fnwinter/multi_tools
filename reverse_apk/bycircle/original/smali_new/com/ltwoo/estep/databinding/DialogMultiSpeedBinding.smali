.class public final Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogMultiSpeedBinding.java"

.field public final guideline11:Landroidx/constraintlayout/widget/Guideline;

.field public final ivCancel:Landroid/widget/ImageView;

.field public final ivConfirm:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final textView38:Landroid/widget/TextView;

.field public final textView39:Landroid/widget/TextView;

.field public final textView40:Landroid/widget/TextView;

.field public final textView41:Landroid/widget/TextView;

.field public final view5:Landroid/view/View;

.field public final wp1:Lcom/aigestudio/wheelpicker/WheelPicker;

.field public final wp2:Lcom/aigestudio/wheelpicker/WheelPicker;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;)V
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
      0
    }
    names = {
      "rootView",
      "guideline11",
      "ivCancel",
      "ivConfirm",
      "textView38",
      "textView39",
      "textView40",
      "textView41",
      "view5",
      "wp1",
      "wp2"
    }
  .end annotation
  .registers 12
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 61
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->guideline11:Landroidx/constraintlayout/widget/Guideline;
  .line 62
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->ivCancel:Landroid/widget/ImageView;
  .line 63
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->ivConfirm:Landroid/widget/ImageView;
  .line 64
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->textView38:Landroid/widget/TextView;
  .line 65
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->textView39:Landroid/widget/TextView;
  .line 66
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->textView40:Landroid/widget/TextView;
  .line 67
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->textView41:Landroid/widget/TextView;
  .line 68
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->view5:Landroid/view/View;
  .line 69
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->wp1:Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 70
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->wp2:Lcom/aigestudio/wheelpicker/WheelPicker;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 15
  .line 100
    sget v0, Lcom/ltwoo/estep/R$id;->guideline11:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v4, :L0
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->iv_confirm:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->textView38:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->textView39:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 130
    sget v0, Lcom/ltwoo/estep/R$id;->textView40:I
  .line 131
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->textView41:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->view5:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v11
    if-eqz v11, :L0
  .line 148
    sget v0, Lcom/ltwoo/estep/R$id;->wp_1:I
  .line 149
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Lcom/aigestudio/wheelpicker/WheelPicker;
    if-eqz v12, :L0
  .line 154
    sget v0, Lcom/ltwoo/estep/R$id;->wp_2:I
  .line 155
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Lcom/aigestudio/wheelpicker/WheelPicker;
    if-eqz v13, :L0
  .line 160
    new-instance v2, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-direct/range { v2 .. v13 }, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/Guideline;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/aigestudio/wheelpicker/WheelPicker;)V
    return-object v2
  :L0
  .line 163
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 164
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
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
  .line 81
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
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
  .line 87
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_multi_speed:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 89
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 91
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogMultiSpeedBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
