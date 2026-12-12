.class public final Lcom/ltwoo/estep/databinding/ActSettingBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActSettingBinding.java"

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final llLang:Landroid/widget/LinearLayout;

.field public final llLogout:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvSetting:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvLang:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "include",
      "llLang",
      "llLogout",
      "rvSetting",
      "tvLang"
    }
  .end annotation
  .registers 7
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->rootView:Landroid/widget/LinearLayout;
  .line 42
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 43
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->llLang:Landroid/widget/LinearLayout;
  .line 44
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->llLogout:Landroid/widget/LinearLayout;
  .line 45
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->rvSetting:Landroidx/recyclerview/widget/RecyclerView;
  .line 46
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->tvLang:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActSettingBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 10
  .line 76
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 77
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 81
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v4
  .line 83
    sget v0, Lcom/ltwoo/estep/R$id;->ll_lang:I
  .line 84
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/LinearLayout;
    if-eqz v5, :L0
  .line 89
    sget v0, Lcom/ltwoo/estep/R$id;->ll_logout:I
  .line 90
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/LinearLayout;
    if-eqz v6, :L0
  .line 95
    sget v0, Lcom/ltwoo/estep/R$id;->rv_setting:I
  .line 96
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v7, :L0
  .line 101
    sget v0, Lcom/ltwoo/estep/R$id;->tv_lang:I
  .line 102
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 107
    new-instance v0, Lcom/ltwoo/estep/databinding/ActSettingBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v8 }, Lcom/ltwoo/estep/databinding/ActSettingBinding;-><init>(Landroid/widget/LinearLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
    return-object v0
  :L0
  .line 110
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 111
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActSettingBinding;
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
  .line 57
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActSettingBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActSettingBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActSettingBinding;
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
  .line 63
    sget v0, Lcom/ltwoo/estep/R$layout;->act_setting:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 65
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 67
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActSettingBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActSettingBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActSettingBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActSettingBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
