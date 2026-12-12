.class public final Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogSpeed2201Binding.java"

.field public final ivCancel:Landroid/widget/ImageView;

.field public final ivConfirm:Landroid/widget/ImageView;

.field public final linearLayout14:Landroid/widget/LinearLayout;

.field public final menuTitle:Landroid/widget/TextView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final textView26:Landroid/widget/TextView;

.field public final tvHigh:Landroid/widget/TextView;

.field public final tvLow:Landroid/widget/TextView;

.field public final tvMiddle:Landroid/widget/TextView;

.field public final view5:Landroid/view/View;

.field public final wpMenu:Lcom/aigestudio/wheelpicker/WheelPicker;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lcom/aigestudio/wheelpicker/WheelPicker;)V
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
      "ivCancel",
      "ivConfirm",
      "linearLayout14",
      "menuTitle",
      "textView26",
      "tvHigh",
      "tvLow",
      "tvMiddle",
      "view5",
      "wpMenu"
    }
  .end annotation
  .registers 12
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 61
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->ivCancel:Landroid/widget/ImageView;
  .line 62
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->ivConfirm:Landroid/widget/ImageView;
  .line 63
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->linearLayout14:Landroid/widget/LinearLayout;
  .line 64
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->menuTitle:Landroid/widget/TextView;
  .line 65
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->textView26:Landroid/widget/TextView;
  .line 66
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->tvHigh:Landroid/widget/TextView;
  .line 67
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->tvLow:Landroid/widget/TextView;
  .line 68
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->tvMiddle:Landroid/widget/TextView;
  .line 69
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->view5:Landroid/view/View;
  .line 70
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->wpMenu:Lcom/aigestudio/wheelpicker/WheelPicker;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->iv_cancel:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->iv_confirm:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->linearLayout14:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/LinearLayout;
    if-eqz v6, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->menu_title:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->textView26:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 130
    sget v0, Lcom/ltwoo/estep/R$id;->tv_high:I
  .line 131
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->tv_low:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->tv_middle:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/TextView;
    if-eqz v11, :L0
  .line 148
    sget v0, Lcom/ltwoo/estep/R$id;->view5:I
  .line 149
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v12
    if-eqz v12, :L0
  .line 154
    sget v0, Lcom/ltwoo/estep/R$id;->wp_menu:I
  .line 155
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Lcom/aigestudio/wheelpicker/WheelPicker;
    if-eqz v13, :L0
  .line 160
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
    move-object v3, p0
    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v13 }, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Lcom/aigestudio/wheelpicker/WheelPicker;)V
    return-object v0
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_speed_2201:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 89
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 91
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogSpeed2201Binding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
