.class public final Lcom/ltwoo/estep/databinding/ActMainBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ActMainBinding.java"

.field public final LLTab1:Landroid/widget/LinearLayout;

.field public final LLTab2:Landroid/widget/LinearLayout;

.field public final LLTab3:Landroid/widget/LinearLayout;

.field public final LLTab4:Landroid/widget/LinearLayout;

.field public final LLTabAdd:Landroid/widget/LinearLayout;

.field public final bottomNavigationBar:Landroid/widget/LinearLayout;

.field public final clRoot:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final ivMainTab1:Landroid/widget/ImageView;

.field public final ivMainTab2:Landroid/widget/ImageView;

.field public final ivMainTab3:Landroid/widget/ImageView;

.field public final ivMainTab4:Landroid/widget/ImageView;

.field public final ivMainTabAdd:Landroid/widget/ImageView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final viewStubMain:Landroid/widget/FrameLayout;

.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/FrameLayout;)V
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
      0,
      0,
      0,
      0
    }
    names = {
      "rootView",
      "LLTab1",
      "LLTab2",
      "LLTab3",
      "LLTab4",
      "LLTabAdd",
      "bottomNavigationBar",
      "clRoot",
      "ivMainTab1",
      "ivMainTab2",
      "ivMainTab3",
      "ivMainTab4",
      "ivMainTabAdd",
      "viewStubMain"
    }
  .end annotation
  .registers 15
  .line 68
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 69
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 70
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab1:Landroid/widget/LinearLayout;
  .line 71
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab2:Landroid/widget/LinearLayout;
  .line 72
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab3:Landroid/widget/LinearLayout;
  .line 73
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTab4:Landroid/widget/LinearLayout;
  .line 74
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->LLTabAdd:Landroid/widget/LinearLayout;
  .line 75
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->bottomNavigationBar:Landroid/widget/LinearLayout;
  .line 76
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->clRoot:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 77
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab1:Landroid/widget/ImageView;
  .line 78
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab2:Landroid/widget/ImageView;
  .line 79
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab3:Landroid/widget/ImageView;
  .line 80
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTab4:Landroid/widget/ImageView;
  .line 81
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->ivMainTabAdd:Landroid/widget/ImageView;
  .line 82
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->viewStubMain:Landroid/widget/FrameLayout;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActMainBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 19
    move-object/from16 v0, p0
  .line 112
    sget v1, Lcom/ltwoo/estep/R$id;->LL_tab_1:I
  .line 113
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/LinearLayout;
    if-eqz v5, :L0
  .line 118
    sget v1, Lcom/ltwoo/estep/R$id;->LL_tab_2:I
  .line 119
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Landroid/widget/LinearLayout;
    if-eqz v6, :L0
  .line 124
    sget v1, Lcom/ltwoo/estep/R$id;->LL_tab_3:I
  .line 125
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/LinearLayout;
    if-eqz v7, :L0
  .line 130
    sget v1, Lcom/ltwoo/estep/R$id;->LL_tab_4:I
  .line 131
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroid/widget/LinearLayout;
    if-eqz v8, :L0
  .line 136
    sget v1, Lcom/ltwoo/estep/R$id;->LL_tab_add:I
  .line 137
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/LinearLayout;
    if-eqz v9, :L0
  .line 142
    sget v1, Lcom/ltwoo/estep/R$id;->bottomNavigationBar:I
  .line 143
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroid/widget/LinearLayout;
    if-eqz v10, :L0
  .line 148
    move-object v11, v0
    check-cast v11, Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 150
    sget v1, Lcom/ltwoo/estep/R$id;->iv_main_tab_1:I
  .line 151
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroid/widget/ImageView;
    if-eqz v12, :L0
  .line 156
    sget v1, Lcom/ltwoo/estep/R$id;->iv_main_tab_2:I
  .line 157
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Landroid/widget/ImageView;
    if-eqz v13, :L0
  .line 162
    sget v1, Lcom/ltwoo/estep/R$id;->iv_main_tab_3:I
  .line 163
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Landroid/widget/ImageView;
    if-eqz v14, :L0
  .line 168
    sget v1, Lcom/ltwoo/estep/R$id;->iv_main_tab_4:I
  .line 169
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/ImageView;
    if-eqz v15, :L0
  .line 174
    sget v1, Lcom/ltwoo/estep/R$id;->iv_main_tab_add:I
  .line 175
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/ImageView;
    if-eqz v16, :L0
  .line 180
    sget v1, Lcom/ltwoo/estep/R$id;->view_stub_main:I
  .line 181
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/FrameLayout;
    if-eqz v17, :L0
  .line 186
    new-instance v0, Lcom/ltwoo/estep/databinding/ActMainBinding;
    move-object v3, v0
    move-object v4, v11
    invoke-direct/range { v3 .. v17 }, Lcom/ltwoo/estep/databinding/ActMainBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/FrameLayout;)V
    return-object v0
  :L0
  .line 190
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 191
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ActMainBinding;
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
  .line 93
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ActMainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActMainBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ActMainBinding;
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
  .line 99
    sget v0, Lcom/ltwoo/estep/R$layout;->act_main:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 101
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 103
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ActMainBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ActMainBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 20
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ActMainBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
  .registers 2
  .line 88
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ActMainBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;
    return-object v0
.end method
