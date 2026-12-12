.class public Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
.super Landroid/widget/LinearLayout;
.implements Lcom/aigestudio/wheelpicker/widgets/IWheelAreaPicker;
.source "WheelAreaPicker.java"

.field private final static ITEM_TEXT_SIZE:F = 18.0F

.field private final static PROVINCE_INITIAL_INDEX:I = 0

.field private final static SELECTED_ITEM_COLOR:Ljava/lang/String; = "#353535"

.field private mAssetManager:Landroid/content/res/AssetManager;

.field private mCityList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;"
    }
  .end annotation
.end field

.field private mCityName:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

.field private mProvinceList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/Province;",
      ">;"
    }
  .end annotation
.end field

.field private mProvinceName:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;

.field private mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;

.field private mWPProvince:Lcom/aigestudio/wheelpicker/WheelPicker;

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 42
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 44
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->initLayoutParams()V
  .line 46
    invoke-direct { p0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->initView(Landroid/content/Context;)V
  .line 48
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mAssetManager:Landroid/content/res/AssetManager;
    invoke-direct { p0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->getJsonDataFromAssets(Landroid/content/res/AssetManager;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceList:Ljava/util/List;
  .line 50
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->obtainProvinceData()V
  .line 52
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->addListenerToWheelPicker()V
    return-void
.end method

.method static synthetic access$000(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
  .registers 1
  .line 24
    iget-object p0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$002(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;Ljava/util/List;)Ljava/util/List;
  .registers 2
  .line 24
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
    return-object p1
.end method

.method static synthetic access$100(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
  .registers 1
  .line 24
    iget-object p0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceList:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$200(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;I)V
  .registers 2
  .line 24
    invoke-direct { p0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->setCityAndAreaData(I)V
    return-void
.end method

.method static synthetic access$300(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Lcom/aigestudio/wheelpicker/WheelPicker;
  .registers 1
  .line 24
    iget-object p0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;
    return-object p0
.end method

.method private addListenerToWheelPicker()V
  .registers 3
  .line 113
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPProvince:Lcom/aigestudio/wheelpicker/WheelPicker;
    new-instance v1, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$1;
    invoke-direct { v1, p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$1;-><init>(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)V
    invoke-virtual { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
  .line 122
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
    new-instance v1, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$2;
    invoke-direct { v1, p0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$2;-><init>(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)V
    invoke-virtual { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
    return-void
.end method

.method private dip2px(Landroid/content/Context;F)I
  .registers 3
  .line 168
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p2, p1
    const/high16 p1, 16128
    add-float/2addr p2, p1
    float-to-int p1, p2
    return p1
.end method

.method private getJsonDataFromAssets(Landroid/content/res/AssetManager;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/res/AssetManager;",
      ")",
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/Province;",
      ">;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L4
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 5
    const/4 v0, 0
  :L0
  .line 59
    const-string v1, "RegionJsonData.dat"
    invoke-virtual { p1, v1 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p1
  .line 60
    new-instance v1, Ljava/io/ObjectInputStream;
    invoke-direct { v1, p1 }, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
  .line 61
    invoke-virtual { v1 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/List;
  :L1
  .line 62
    invoke-virtual { v1 }, Ljava/io/ObjectInputStream;->close()V
  :L2
    goto :L6
  :L3
    move-exception v0
    goto :L5
  :L4
    move-exception p1
    move-object v2, v0
    move-object v0, p1
    move-object p1, v2
  :L5
  .line 64
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L6
    return-object p1
.end method

.method private initLayoutParams()V
  .registers 4
  .line 70
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mLayoutParams:Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 5
  .line 71
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V
  .line 72
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mLayoutParams:Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, 0
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I
    return-void
.end method

.method private initView(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 76
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->setOrientation(I)V
  .line 78
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mContext:Landroid/content/Context;
  .line 80
    invoke-virtual { p1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mAssetManager:Landroid/content/res/AssetManager;
  .line 82
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceName:Ljava/util/List;
  .line 83
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityName:Ljava/util/List;
  .line 85
    new-instance v0, Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-direct { v0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPProvince:Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 86
    new-instance v0, Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-direct { v0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 87
    new-instance v0, Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-direct { v0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 89
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPProvince:Lcom/aigestudio/wheelpicker/WheelPicker;
    const/high16 v0, 16256
    invoke-direct { p0, p1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->initWheelPicker(Lcom/aigestudio/wheelpicker/WheelPicker;F)V
  .line 90
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
    const/high16 v0, 16320
    invoke-direct { p0, p1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->initWheelPicker(Lcom/aigestudio/wheelpicker/WheelPicker;F)V
  .line 91
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-direct { p0, p1, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->initWheelPicker(Lcom/aigestudio/wheelpicker/WheelPicker;F)V
    return-void
.end method

.method private initWheelPicker(Lcom/aigestudio/wheelpicker/WheelPicker;F)V
  .registers 4
  .line 95
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mLayoutParams:Landroid/widget/LinearLayout$LayoutParams;
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 96
    iget-object p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mContext:Landroid/content/Context;
    const/high16 v0, 16784
    invoke-direct { p0, p2, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->dip2px(Landroid/content/Context;F)I
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setItemTextSize(I)V
  .line 97
    const-string p2, "#353535"
    invoke-static { p2 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemTextColor(I)V
    const/4 p2, 1
  .line 98
    invoke-virtual { p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setCurved(Z)V
  .line 99
    iget-object p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mLayoutParams:Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual { p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 100
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->addView(Landroid/view/View;)V
    return-void
.end method

.method private obtainProvinceData()V
  .registers 4
  .line 104
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/aigestudio/wheelpicker/model/Province;
  .line 105
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceName:Ljava/util/List;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/model/Province;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 107
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPProvince:Lcom/aigestudio/wheelpicker/WheelPicker;
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceName:Ljava/util/List;
    invoke-virtual { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
    const/4 v0, 0
  .line 108
    invoke-direct { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->setCityAndAreaData(I)V
    return-void
.end method

.method private setCityAndAreaData(I)V
  .registers 4
  .line 133
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/aigestudio/wheelpicker/model/Province;
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/model/Province;->getCity()Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
  .line 136
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityName:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->clear()V
  .line 137
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/aigestudio/wheelpicker/model/City;
  .line 138
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityName:Ljava/util/List;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/model/City;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 139
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityName:Ljava/util/List;
    invoke-virtual { p1, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 140
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  .line 143
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/aigestudio/wheelpicker/model/City;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/model/City;->getArea()Ljava/util/List;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 144
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { p1, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
    return-void
.end method

.method public getArea()Ljava/lang/String;
  .registers 3
  .line 159
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/aigestudio/wheelpicker/model/City;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/model/City;->getArea()Ljava/util/List;
    move-result-object v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPArea:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    return-object v0
.end method

.method public getCity()Ljava/lang/String;
  .registers 3
  .line 154
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mCityList:Ljava/util/List;
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPCity:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/aigestudio/wheelpicker/model/City;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/model/City;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getProvince()Ljava/lang/String;
  .registers 3
  .line 149
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mProvinceList:Ljava/util/List;
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->mWPProvince:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/aigestudio/wheelpicker/model/Province;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/model/Province;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public hideArea()V
  .registers 2
    const/4 v0, 2
  .line 164
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->removeViewAt(I)V
    return-void
.end method
