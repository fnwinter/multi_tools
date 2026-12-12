.class public final enum Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
.super Ljava/lang/Enum;
.source "DeviceConfig2501.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "FrontPolicy"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;",
    "",
    "<init>",
    "(Ljava/lang/String;I)V",
    "HAS_NONE",
    "HAS_FRONT",
    "QUERY_DEVICE",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private final static synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private final static synthetic $VALUES:[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;

.field public final static enum HAS_FRONT:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;

.field public final static enum HAS_NONE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;

.field public final static enum QUERY_DEVICE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;

.method private final static synthetic $values()[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
  .registers 3
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->HAS_NONE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->HAS_FRONT:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    sget-object v2, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->QUERY_DEVICE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    filled-new-array { v0, v1, v2 }, [Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 41
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    const-string v1, "HAS_NONE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->HAS_NONE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
  .line 50
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    const-string v1, "HAS_FRONT"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->HAS_FRONT:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
  .line 53
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    const-string v1, "QUERY_DEVICE"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->QUERY_DEVICE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->$values()[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->$VALUES:[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    check-cast v0, [Ljava/lang/Enum;
    invoke-static { v0 }, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 39
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/enums/EnumEntries<",
      "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;",
      ">;"
    }
  .end annotation
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
  .registers 2
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    return-object p0
.end method

.method public static values()[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->$VALUES:[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    invoke-virtual { v0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    return-object v0
.end method
