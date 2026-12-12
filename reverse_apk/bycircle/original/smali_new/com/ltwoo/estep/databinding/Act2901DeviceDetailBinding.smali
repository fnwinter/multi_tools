.class public final Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
.super Ljava/lang/Object;
.implements Landroidx/viewbinding/ViewBinding;
.source "Act2901DeviceDetailBinding.java"

.field public final batteryTxt:Landroid/widget/TextView;

.field public final deviceName:Landroid/widget/TextView;

.field public final deviceVersion:Landroid/widget/TextView;

.field public final guideline4:Landroidx/constraintlayout/widget/Guideline;

.field public final include:Lcom/ltwoo/estep/databinding/TopBarBinding;

.field public final itemDeviceImg:Landroid/widget/ImageView;

.field public final ivBattery:Landroid/widget/ImageView;

.field public final ivDeviceImg:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvFun:Landroidx/recyclerview/widget/RecyclerView;

.field public final textView7:Landroid/widget/TextView;

.field public final tvSn:Landroid/widget/TextView;

.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
      "guideline4",
      "include",
      "itemDeviceImg",
      "ivBattery",
      "ivDeviceImg",
      "rvFun",
      "textView7",
      "tvSn"
    }
  .end annotation
  .registers 13
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 63
    iput-object p1, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
  .line 64
    iput-object p2, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
  .line 65
    iput-object p3, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
  .line 66
    iput-object p4, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 67
    iput-object p5, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->guideline4:Landroidx/constraintlayout/widget/Guideline;
  .line 68
    iput-object p6, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
  .line 69
    iput-object p7, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->itemDeviceImg:Landroid/widget/ImageView;
  .line 70
    iput-object p8, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
  .line 71
    iput-object p9, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->ivDeviceImg:Landroid/widget/ImageView;
  .line 72
    iput-object p10, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->rvFun:Landroidx/recyclerview/widget/RecyclerView;
  .line 73
    iput-object p11, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->textView7:Landroid/widget/TextView;
  .line 74
    iput-object p12, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->tvSn:Landroid/widget/TextView;
    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rootView"
    }
  .end annotation
  .registers 16
  .line 104
    sget v0, Lcom/ltwoo/estep/R$id;->battery_txt:I
  .line 105
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v4, v1
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L0
  .line 110
    sget v0, Lcom/ltwoo/estep/R$id;->device_name:I
  .line 111
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v5, v1
    check-cast v5, Landroid/widget/TextView;
    if-eqz v5, :L0
  .line 116
    sget v0, Lcom/ltwoo/estep/R$id;->device_version:I
  .line 117
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v6, v1
    check-cast v6, Landroid/widget/TextView;
    if-eqz v6, :L0
  .line 122
    sget v0, Lcom/ltwoo/estep/R$id;->guideline4:I
  .line 123
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroidx/constraintlayout/widget/Guideline;
    if-eqz v7, :L0
  .line 128
    sget v0, Lcom/ltwoo/estep/R$id;->include:I
  .line 129
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 133
    invoke-static { v1 }, Lcom/ltwoo/estep/databinding/TopBarBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/TopBarBinding;
    move-result-object v8
  .line 135
    sget v0, Lcom/ltwoo/estep/R$id;->item_device_img:I
  .line 136
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v9, v1
    check-cast v9, Landroid/widget/ImageView;
    if-eqz v9, :L0
  .line 141
    sget v0, Lcom/ltwoo/estep/R$id;->iv_battery:I
  .line 142
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v10, v1
    check-cast v10, Landroid/widget/ImageView;
    if-eqz v10, :L0
  .line 147
    sget v0, Lcom/ltwoo/estep/R$id;->iv_device_img:I
  .line 148
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v11, v1
    check-cast v11, Landroid/widget/ImageView;
    if-eqz v11, :L0
  .line 153
    sget v0, Lcom/ltwoo/estep/R$id;->rv_fun:I
  .line 154
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v12, v1
    check-cast v12, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v12, :L0
  .line 159
    sget v0, Lcom/ltwoo/estep/R$id;->textView7:I
  .line 160
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v13, v1
    check-cast v13, Landroid/widget/TextView;
    if-eqz v13, :L0
  .line 165
    sget v0, Lcom/ltwoo/estep/R$id;->tv_sn:I
  .line 166
    invoke-static { p0, v0 }, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object v14, v1
    check-cast v14, Landroid/widget/TextView;
    if-eqz v14, :L0
  .line 171
    new-instance v2, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    move-object v3, p0
    check-cast v3, Landroid/widget/LinearLayout;
    invoke-direct/range { v2 .. v14 }, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/constraintlayout/widget/Guideline;Lcom/ltwoo/estep/databinding/TopBarBinding;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    return-object v2
  :L0
  .line 175
    invoke-virtual { p0 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;
    move-result-object p0
  .line 176
    new-instance v0, Ljava/lang/NullPointerException;
    const-string v1, "Missing required view with ID: "
    invoke-virtual { v1, p0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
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
  .line 85
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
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
  .line 91
    sget v0, Lcom/ltwoo/estep/R$layout;->act_2901_device_detail:I
    const/4 v1, 0
    invoke-virtual { p0, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    if-eqz p2, :L0
  .line 93
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
  :L0
  .line 95
    invoke-static { p0 }, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->bind(Landroid/view/View;)Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;
    move-result-object p0
    return-object p0
.end method

.method public bridge synthetic getRoot()Landroid/view/View;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->getRoot()Landroid/widget/LinearLayout;
    move-result-object v0
    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
  .registers 2
  .line 80
    iget-object v0, p0, Lcom/ltwoo/estep/databinding/Act2901DeviceDetailBinding;->rootView:Landroid/widget/LinearLayout;
    return-object v0
.end method
