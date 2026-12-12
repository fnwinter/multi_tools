.class public final Lcom/ltwoo/estep/databinding/ItemMenuBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "ItemMenuBinding.java"

.field public final ivRightIcon:Landroid/widget/ImageView;

.field public final menuIcon:Landroid/widget/ImageView;

.field public final menuTitle:Landroid/widget/TextView;

.field public final menuValue:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final vMenuLine:Landroid/view/View;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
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
      "ivRightIcon",
      "menuIcon",
      "menuTitle",
      "menuValue",
      "vMenuLine"
    }
  .end annotation
  .registers 7
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->rootView:Landroid/widget/LinearLayout;
  .line 42
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->ivRightIcon:Landroid/widget/ImageView;
  .line 43
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuIcon:Landroid/widget/ImageView;
  .line 44
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuTitle:Landroid/widget/TextView;
  .line 45
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->menuValue:Landroid/widget/TextView;
  .line 46
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->vMenuLine:Landroid/view/View;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemMenuBinding;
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
    sget v0, Lcom/ltwoo/estep/R$id;->iv_right_icon:I
  .line 77
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 82
    sget v0, Lcom/ltwoo/estep/R$id;->menu_icon:I
  .line 83
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/ImageView;
    if-eqz v5, :L0
  .line 88
    sget v0, Lcom/ltwoo/estep/R$id;->menu_title:I
  .line 89
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 94
    sget v0, Lcom/ltwoo/estep/R$id;->menu_value:I
  .line 95
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 100
    sget v0, Lcom/ltwoo/estep/R$id;->v_menu_line:I
  .line 101
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v8
    if-eqz v8, :L0
  .line 106
    new-instance v0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v8 }, Lcom/ltwoo/estep/databinding/ItemMenuBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    return-object v0
  :L0
  .line 109
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 110
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/ItemMenuBinding;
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
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/ItemMenuBinding;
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
    sget v0, Lcom/ltwoo/estep/R$layout;->item_menu:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 65
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 67
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/ItemMenuBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/ItemMenuBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
