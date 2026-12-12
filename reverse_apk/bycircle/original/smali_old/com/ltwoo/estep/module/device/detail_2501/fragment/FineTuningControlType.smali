.class public final enum Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
.super Ljava/lang/Enum;
.source "FineTuningControlType.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;",
    "",
    "<init>",
    "(Ljava/lang/String;I)V",
    "ADD",
    "REDUCE",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field private final static synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private final static synthetic $VALUES:[Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;

.field public final static enum ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;

.field public final static enum REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;

.method private final static synthetic $values()[Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
  .registers 2
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    filled-new-array { v0, v1 }, [Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 4
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    const-string v1, "ADD"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
  .line 5
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    const-string v1, "REDUCE"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->$values()[Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->$VALUES:[Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    check-cast v0, [Ljava/lang/Enum;
    invoke-static { v0 }, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 3
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/enums/EnumEntries<",
      "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;",
      ">;"
    }
  .end annotation
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
  .registers 2
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
  .line 6
    check-cast p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    return-object p0
.end method

.method public static values()[Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->$VALUES:[Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-virtual { v0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
  .line 6
    check-cast v0, [Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    return-object v0
.end method
