.class public final Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogShifterUpdateBinding.java"

.field public final dialogTip:Landroid/widget/TextView;

.field public final dialogTitle:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvUpdateRd:Landroid/widget/TextView;

.field public final tvUpdateShifter:Landroid/widget/TextView;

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
      "tvUpdateRd",
      "tvUpdateShifter"
    }
  .end annotation
  .registers 6
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->rootView:Landroid/widget/LinearLayout;
  .line 38
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->dialogTip:Landroid/widget/TextView;
  .line 39
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->dialogTitle:Landroid/widget/TextView;
  .line 40
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->tvUpdateRd:Landroid/widget/TextView;
  .line 41
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->tvUpdateShifter:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 71
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_tip:I
  .line 72
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 77
    sget v0, Lcom/ltwoo/estep/R$id;->dialog_title:I
  .line 78
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 83
    sget v0, Lcom/ltwoo/estep/R$id;->tv_update_rd:I
  .line 84
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 89
    sget v0, Lcom/ltwoo/estep/R$id;->tv_update_shifter:I
  .line 90
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 95
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 98
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 99
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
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
  .line 52
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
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
  .line 58
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_shifter_update:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 60
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 62
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 18
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogShifterUpdateBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
