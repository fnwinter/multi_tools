.class public final Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act2501DeviceInfoBinding.java"

.field public final imageView:Landroid/widget/ImageView;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final menuIcon:Landroid/widget/ImageView;

.field public final menuTitle:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView21:Landroid/widget/TextView;

.field public final tvChannel:Landroid/widget/TextView;

.field public final tvSpeed:Landroid/widget/TextView;

.field public final vMenuLine:Landroid/view/View;

.field public final vMenuLine2:Landroid/view/View;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V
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
      0
    }
    names = {
      "rootView",
      "imageView",
      "include",
      "menuIcon",
      "menuTitle",
      "textView21",
      "tvChannel",
      "tvSpeed",
      "vMenuLine",
      "vMenuLine2"
    }
  .end annotation
  .registers 11
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->rootView:Landroid/widget/LinearLayout;
  .line 55
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->imageView:Landroid/widget/ImageView;
  .line 56
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 57
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->menuIcon:Landroid/widget/ImageView;
  .line 58
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->menuTitle:Landroid/widget/TextView;
  .line 59
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->textView21:Landroid/widget/TextView;
  .line 60
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->tvChannel:Landroid/widget/TextView;
  .line 61
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->tvSpeed:Landroid/widget/TextView;
  .line 62
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->vMenuLine:Landroid/view/View;
  .line 63
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->vMenuLine2:Landroid/view/View;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 14
  .line 93
    sget v0, Lcom/ltwoo/estep/R$id;->imageView:I
  .line 94
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/ImageView;
    if-eqz v4, :L0
  .line 99
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 100
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 104
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v5
  .line 106
    sget v0, Lcom/ltwoo/estep/R$id;->menu_icon:I
  .line 107
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/ImageView;
    if-eqz v6, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$id;->menu_title:I
  .line 113
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/widget/TextView;
    if-eqz v7, :L0
  .line 118
    sget v0, Lcom/ltwoo/estep/R$id;->textView21:I
  .line 119
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v8, v1
    check-cast v8, Landroid/widget/TextView;
    if-eqz v8, :L0
  .line 124
    sget v0, Lcom/ltwoo/estep/R$id;->tv_channel:I
  .line 125
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/TextView;
    if-eqz v9, :L0
  .line 130
    sget v0, Lcom/ltwoo/estep/R$id;->tv_speed:I
  .line 131
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/TextView;
    if-eqz v10, :L0
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->v_menu_line:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v11
    if-eqz v11, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->v_menu_line2:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v12
    if-eqz v12, :L0
  .line 148
    new-instance v0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    move-object v2, v0
    invoke-direct/range { v2 .. v12 }, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;)V
    return-object v0
  :L0
  .line 151
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 152
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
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
  .line 74
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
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
  .line 80
    sget v0, Lcom/ltwoo/estep/R$layout;->act_2501_device_info:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 82
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 84
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 69
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
