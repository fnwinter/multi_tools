.class public final Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act2601DeviceDetailBinding.java"

.field public final batteryTxt:Landroid/widget/TextView;

.field public final deviceName:Landroid/widget/TextView;

.field public final deviceVersion:Landroid/widget/TextView;

.field public final dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final ivBattery:Landroid/widget/ImageView;

.field public final ivManage:Landroid/widget/ImageView;

.field public final llDd:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final textView7:Landroid/widget/TextView;

.field public final vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ViewPagerForScrollView;)V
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
      0
    }
    names = {
      "rootView",
      "batteryTxt",
      "deviceName",
      "deviceVersion",
      "dslTabLayout",
      "include",
      "itemDeviceImg",
      "ivBattery",
      "ivManage",
      "llDd",
      "textView7",
      "vpCtrl"
    }
  .end annotation
  .registers 13
  .line 63
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 64
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 65
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
  .line 66
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
  .line 67
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 68
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
  .line 69
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 70
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 71
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
  .line 72
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
  .line 73
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->llDd:Landroid/widget/LinearLayout;
  .line 74
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->textView7:Landroid/widget/TextView;
  .line 75
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 16
  .line 105
    sget v0, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 106
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 111
    sget v0, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 112
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 117
    sget v0, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 118
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 123
    sget v0, Lcom/ltwoo/estep/R$id;->dslTabLayout:I
  .line 124
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v7, :L0
  .line 129
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 130
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 134
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v8
  .line 136
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 137
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 142
    sget v0, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 143
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 148
    sget v0, Lcom/ltwoo/estep/R$id;->iv_manage:I
  .line 149
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 154
    move-object v12, p0
    check-cast v12, Landroid/widget/LinearLayout;
  .line 156
    sget v0, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 157
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 162
    sget v0, Lcom/ltwoo/estep/R$id;->vp_ctrl:I
  .line 163
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v14, v1
    check-cast v14, Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    if-eqz v14, :L0
  .line 168
    new-instance p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-object v2, p0
    move-object v3, v12
    invoke-direct/range { v2 .. v14 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/angcyo/tablayout/DslTabLayout;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/ltwoo/estep/view/ViewPagerForScrollView;)V
    return-object p0
  :L0
  .line 172
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 173
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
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
  .line 86
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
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
  .line 92
    sget v0, Lcom/ltwoo/estep/R$layout;->act_2601_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 94
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 96
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
