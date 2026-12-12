.class public final enum Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
.super Ljava/lang/Enum;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "AutoDetectionPref"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/hbb20/CountryCodePicker$AutoDetectionPref;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum LOCALE_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum LOCALE_NETWORK_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum LOCALE_ONLY:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum LOCALE_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum LOCALE_SIM_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum NETWORK_LOCALE_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum NETWORK_ONLY:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum NETWORK_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum NETWORK_SIM_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum SIM_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum SIM_LOCALE_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum SIM_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum SIM_NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field public final static enum SIM_ONLY:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field representation:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 18
  .line 2535
    new-instance v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v1, 0
    const-string v2, "1"
    const-string v3, "SIM_ONLY"
    invoke-direct { v0, v3, v1, v2 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_ONLY:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2536
    new-instance v1, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v2, 1
    const-string v3, "2"
    const-string v4, "NETWORK_ONLY"
    invoke-direct { v1, v4, v2, v3 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->NETWORK_ONLY:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2537
    new-instance v2, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v3, 2
    const-string v4, "3"
    const-string v5, "LOCALE_ONLY"
    invoke-direct { v2, v5, v3, v4 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->LOCALE_ONLY:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2538
    new-instance v3, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v4, 3
    const-string v5, "12"
    const-string v6, "SIM_NETWORK"
    invoke-direct { v3, v6, v4, v5 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v3, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2539
    new-instance v4, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v5, 4
    const-string v6, "21"
    const-string v7, "NETWORK_SIM"
    invoke-direct { v4, v7, v5, v6 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v4, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->NETWORK_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2540
    new-instance v5, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v6, 5
    const-string v7, "13"
    const-string v8, "SIM_LOCALE"
    invoke-direct { v5, v8, v6, v7 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v5, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2541
    new-instance v6, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v7, 6
    const-string v8, "31"
    const-string v9, "LOCALE_SIM"
    invoke-direct { v6, v9, v7, v8 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v6, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->LOCALE_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2542
    new-instance v7, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v8, 7
    const-string v9, "23"
    const-string v10, "NETWORK_LOCALE"
    invoke-direct { v7, v10, v8, v9 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v7, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2543
    new-instance v8, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v9, 8
    const-string v10, "32"
    const-string v11, "LOCALE_NETWORK"
    invoke-direct { v8, v11, v9, v10 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v8, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->LOCALE_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2544
    new-instance v9, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v10, 9
    const-string v11, "123"
    const-string v12, "SIM_NETWORK_LOCALE"
    invoke-direct { v9, v12, v10, v11 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v9, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2545
    new-instance v10, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v11, 10
    const-string v12, "132"
    const-string v13, "SIM_LOCALE_NETWORK"
    invoke-direct { v10, v13, v11, v12 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v10, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_LOCALE_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2546
    new-instance v11, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v12, 11
    const-string v13, "213"
    const-string v14, "NETWORK_SIM_LOCALE"
    invoke-direct { v11, v14, v12, v13 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v11, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->NETWORK_SIM_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2547
    new-instance v12, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v13, 12
    const-string v14, "231"
    const-string v15, "NETWORK_LOCALE_SIM"
    invoke-direct { v12, v15, v13, v14 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v12, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->NETWORK_LOCALE_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2548
    new-instance v13, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v14, 13
    const-string v15, "312"
    move-object/from16 v16, v12
    const-string v12, "LOCALE_SIM_NETWORK"
    invoke-direct { v13, v12, v14, v15 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v13, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->LOCALE_SIM_NETWORK:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 2549
    new-instance v14, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/16 v12, 14
    const-string v15, "321"
    move-object/from16 v17, v13
    const-string v13, "LOCALE_NETWORK_SIM"
    invoke-direct { v14, v13, v12, v15 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v14, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->LOCALE_NETWORK_SIM:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    move-object/from16 v12, v16
    move-object/from16 v13, v17
  .line 2534
    filled-new-array/range { v0 .. v14 }, [Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    move-result-object v0
    sput-object v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->$VALUES:[Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      0
    }
    names = {
      "$enum$name",
      "$enum$ordinal",
      "representation"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 2553
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 2554
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->representation:Ljava/lang/String;
    return-void
.end method

.method public static getPrefForValue(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 6
  .line 2558
    invoke-static { }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->values()[Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
  .line 2559
    iget-object v4, v3, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->representation:Ljava/lang/String;
    invoke-virtual { v4, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
    return-object v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 2563
    sget-object p0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 2534
    const-class v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    return-object p0
.end method

.method public static values()[Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .registers 1
  .line 2534
    sget-object v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->$VALUES:[Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    invoke-virtual { v0 }, [Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    return-object v0
.end method
