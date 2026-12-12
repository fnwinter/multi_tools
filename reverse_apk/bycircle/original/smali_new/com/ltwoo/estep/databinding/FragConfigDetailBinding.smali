.class public final Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "FragConfigDetailBinding.java"

.field public final btnOk:Landroid/widget/TextView;

.field public final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final llAutoHalfGear:Landroid/widget/LinearLayout;

.field public final llData:Landroid/widget/LinearLayout;

.field public final llGearProtect:Landroid/widget/LinearLayout;

.field public final llOneTouch:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/core/widget/NestedScrollView;

.field public final rvValue:Landroidx/recyclerview/widget/RecyclerView;

.field public final sbOneTouch:Lcom/kyleduo/switchbutton/SwitchButton;

.field public final swAutoHalfGear:Lcom/kyleduo/switchbutton/SwitchButton;

.field public final swGearProtect:Lcom/kyleduo/switchbutton/SwitchButton;

.field public final tabFd:Landroid/widget/TextView;

.field public final tvNoData:Landroid/widget/TextView;

.field public final tvShiftSpeed:Landroid/widget/TextView;

.field public final tvSpeed:Landroid/widget/TextView;

.method private constructor <init>(Landroidx/core/widget/NestedScrollView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Lcom/kyleduo/switchbutton/SwitchButton;Lcom/kyleduo/switchbutton/SwitchButton;Lcom/kyleduo/switchbutton/SwitchButton;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      0,
      0
    }
    names = {
      "rootView",
      "btnOk",
      "dslTabLayout",
      "llAutoHalfGear",
      "llData",
      "llGearProtect",
      "llOneTouch",
      "rvValue",
      "sbOneTouch",
      "swAutoHalfGear",
      "swGearProtect",
      "tabFd",
      "tvNoData",
      "tvShiftSpeed",
      "tvSpeed"
    }
  .end annotation
  .registers 16
  .line 74
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 75
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->rootView:Landroidx/core/widget/NestedScrollView;
  .line 76
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->btnOk:Landroid/widget/TextView;
  .line 77
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 78
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llAutoHalfGear:Landroid/widget/LinearLayout;
  .line 79
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llData:Landroid/widget/LinearLayout;
  .line 80
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llGearProtect:Landroid/widget/LinearLayout;
  .line 81
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llOneTouch:Landroid/widget/LinearLayout;
  .line 82
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->rvValue:Landroidx/recyclerview/widget/RecyclerView;
  .line 83
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->sbOneTouch:Lcom/kyleduo/switchbutton/SwitchButton;
  .line 84
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swAutoHalfGear:Lcom/kyleduo/switchbutton/SwitchButton;
  .line 85
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swGearProtect:Lcom/kyleduo/switchbutton/SwitchButton;
  .line 86
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tabFd:Landroid/widget/TextView;
  .line 87
    iput-object p13, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvNoData:Landroid/widget/TextView;
  .line 88
    iput-object p14, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvShiftSpeed:Landroid/widget/TextView;
  .line 89
    iput-object p15, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvSpeed:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 20
    move-object/from16 v0, p0
  .line 119
    sget v1, Lcom/ltwoo/estep/R$id;->btn_ok:I
  .line 120
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v5, v2
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 125
    sget v1, Lcom/ltwoo/estep/R$id;->dslTabLayout:I
  .line 126
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v6, :L0
  .line 131
    sget v1, Lcom/ltwoo/estep/R$id;->ll_auto_half_gear:I
  .line 132
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v7, v2
    check-cast v7, Landroid/widget/LinearLayout;
    if-eqz v7, :L0
  .line 137
    sget v1, Lcom/ltwoo/estep/R$id;->ll_data:I
  .line 138
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v8, v2
    check-cast v8, Landroid/widget/LinearLayout;
    if-eqz v8, :L0
  .line 143
    sget v1, Lcom/ltwoo/estep/R$id;->ll_gear_protect:I
  .line 144
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v9, v2
    check-cast v9, Landroid/widget/LinearLayout;
    if-eqz v9, :L0
  .line 149
    sget v1, Lcom/ltwoo/estep/R$id;->ll_one_touch:I
  .line 150
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v10, v2
    check-cast v10, Landroid/widget/LinearLayout;
    if-eqz v10, :L0
  .line 155
    sget v1, Lcom/ltwoo/estep/R$id;->rv_value:I
  .line 156
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v11, :L0
  .line 161
    sget v1, Lcom/ltwoo/estep/R$id;->sb_one_touch:I
  .line 162
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Lcom/kyleduo/switchbutton/SwitchButton;
    if-eqz v12, :L0
  .line 167
    sget v1, Lcom/ltwoo/estep/R$id;->sw_auto_half_gear:I
  .line 168
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v13, v2
    check-cast v13, Lcom/kyleduo/switchbutton/SwitchButton;
    if-eqz v13, :L0
  .line 173
    sget v1, Lcom/ltwoo/estep/R$id;->sw_gear_protect:I
  .line 174
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v14, v2
    check-cast v14, Lcom/kyleduo/switchbutton/SwitchButton;
    if-eqz v14, :L0
  .line 179
    sget v1, Lcom/ltwoo/estep/R$id;->tab_fd:I
  .line 180
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object v15, v2
    check-cast v15, Landroid/widget/TextView;
    if-eqz v15, :L0
  .line 185
    sget v1, Lcom/ltwoo/estep/R$id;->tv_noData:I
  .line 186
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v16, v2
    check-cast v16, Landroid/widget/TextView;
    if-eqz v16, :L0
  .line 191
    sget v1, Lcom/ltwoo/estep/R$id;->tv_shift_speed:I
  .line 192
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v17, v2
    check-cast v17, Landroid/widget/TextView;
    if-eqz v17, :L0
  .line 197
    sget v1, Lcom/ltwoo/estep/R$id;->tv_speed:I
  .line 198
    invoke-static { v0, v1 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v2
    move-object/from16 v18, v2
    check-cast v18, Landroid/widget/TextView;
    if-eqz v18, :L0
  .line 203
    new-instance v3, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    move-object v4, v0
    check-cast v4, Landroidx/core/widget/NestedScrollView;
    invoke-direct/range { v3 .. v18 }, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;-><init>(Landroidx/core/widget/NestedScrollView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Lcom/kyleduo/switchbutton/SwitchButton;Lcom/kyleduo/switchbutton/SwitchButton;Lcom/kyleduo/switchbutton/SwitchButton;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v3
  :L0
  .line 207
    invoke-virtual { v0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object v0
  .line 208
    new-instance v1, Ljava/lang/NullPointerException;
    const-string v2, "Missing required view with ID: "
    invoke-virtual { v2, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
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
  .line 100
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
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
  .line 106
    sget v0, Lcom/ltwoo/estep/R$layout;->frag_config_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 108
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 110
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 22
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->getRoot()Landroidx/core/widget/NestedScrollView;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroidx/core/widget/NestedScrollView;
  .registers 2
  .line 95
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->rootView:Landroidx/core/widget/NestedScrollView;
    return-object v0
.end method
