.class public final Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "DialogCommMenuBinding.java"

.field public final llCommMenuFollow:Landroid/widget/LinearLayout;

.field public final llCommMenuHome:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "rootView",
      "llCommMenuFollow",
      "llCommMenuHome"
    }
  .end annotation
  .registers 4
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->rootView:Landroid/widget/LinearLayout;
  .line 30
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->llCommMenuFollow:Landroid/widget/LinearLayout;
  .line 31
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->llCommMenuHome:Landroid/widget/LinearLayout;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 4
  .line 61
    sget v0, Lcom/ltwoo/estep/R$id;->ll_comm_menu_follow:I
  .line 62
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/LinearLayout;
    if-eqz v1, :L0
  .line 67
    sget v0, Lcom/ltwoo/estep/R$id;->ll_comm_menu_home:I
  .line 68
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/LinearLayout;
    if-eqz v2, :L0
  .line 73
    new-instance v0, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
    check-cast p0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p0, v1, v2 }, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V
    return-object v0
  :L0
  .line 75
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 76
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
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
  .line 42
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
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
  .line 48
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_comm_menu:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 50
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 52
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 17
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 37
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/DialogCommMenuBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
