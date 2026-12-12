.class public final Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActTroubleshootingBinding.java"

.field public final etContent:Landroid/widget/EditText;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvList:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvSearch:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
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
      "etContent",
      "include",
      "rvList",
      "tvSearch"
    }
  .end annotation
  .registers 6
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->rootView:Landroid/widget/LinearLayout;
  .line 39
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->etContent:Landroid/widget/EditText;
  .line 40
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 41
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->rvList:Landroidx/recyclerview/widget/RecyclerView;
  .line 42
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->tvSearch:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 9
  .line 72
    sget v0, Lcom/ltwoo/estep/R$id;->et_content:I
  .line 73
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/EditText;
    if-eqz v4, :L0
  .line 78
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 79
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 83
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v5
  .line 85
    sget v0, Lcom/ltwoo/estep/R$id;->rv_list:I
  .line 86
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v6, :L0
  .line 91
    sget v0, Lcom/ltwoo/estep/R$id;->tv_search:I
  .line 92
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 97
    new-instance v0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v7 }, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/EditText;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 100
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 101
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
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
  .line 53
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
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
  .line 59
    sget v0, Lcom/ltwoo/estep/R$layout;->act_troubleshooting:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 61
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 63
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActTroubleshootingBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
