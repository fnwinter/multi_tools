.class public final Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogShifterTip2Binding.java"

.field public final dialogTip:Landroid/widget/TextView;

.field public final dialogTitle:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvCancel:Landroid/widget/TextView;

.field public final tvOk:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "dialogTip",
      "dialogTitle",
      "tvCancel",
      "tvOk"
    }
  .end annotation
  .registers 6
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->rootView:Landroid/widget/LinearLayout;
  .line 37
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->dialogTip:Landroid/widget/TextView;
  .line 38
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->dialogTitle:Landroid/widget/TextView;
  .line 39
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->tvCancel:Landroid/widget/TextView;
  .line 40
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->tvOk:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 70
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_tip:I
  .line 71
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 76
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_title:I
  .line 77
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 82
    sget v0, Lcom/ltwoo/estep/R$id;->tv_cancel:I
  .line 83
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 88
    sget v0, Lcom/ltwoo/estep/R$id;->tv_ok:I
  .line 89
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 94
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 97
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 98
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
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
  .line 51
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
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
  .line 57
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_shifter_tip_2:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 59
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 61
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 18
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 46
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogShifterTip2Binding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
