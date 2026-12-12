.class public final enum Lcom/ltwoo/estep/utils/TipEnum;
.super Ljava/lang/Enum;
.source "Extensions.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/ltwoo/estep/utils/TipEnum;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/TipEnum;",
    "",
    "<init>",
    "(Ljava/lang/String;I)V",
    "NOT_LOGIN",
    "OFFLINE",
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

.field private final static synthetic $VALUES:[Lcom/ltwoo/estep/utils/TipEnum;

.field public final static enum NOT_LOGIN:Lcom/ltwoo/estep/utils/TipEnum;

.field public final static enum OFFLINE:Lcom/ltwoo/estep/utils/TipEnum;

.method private final static synthetic $values()[Lcom/ltwoo/estep/utils/TipEnum;
  .registers 2
    sget-object v0, Lcom/ltwoo/estep/utils/TipEnum;->NOT_LOGIN:Lcom/ltwoo/estep/utils/TipEnum;
    sget-object v1, Lcom/ltwoo/estep/utils/TipEnum;->OFFLINE:Lcom/ltwoo/estep/utils/TipEnum;
    filled-new-array { v0, v1 }, [Lcom/ltwoo/estep/utils/TipEnum;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 84
    new-instance v0, Lcom/ltwoo/estep/utils/TipEnum;
    const-string v1, "NOT_LOGIN"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/utils/TipEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/utils/TipEnum;->NOT_LOGIN:Lcom/ltwoo/estep/utils/TipEnum;
  .line 85
    new-instance v0, Lcom/ltwoo/estep/utils/TipEnum;
    const-string v1, "OFFLINE"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/ltwoo/estep/utils/TipEnum;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/ltwoo/estep/utils/TipEnum;->OFFLINE:Lcom/ltwoo/estep/utils/TipEnum;
    invoke-static { }, Lcom/ltwoo/estep/utils/TipEnum;->$values()[Lcom/ltwoo/estep/utils/TipEnum;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/utils/TipEnum;->$VALUES:[Lcom/ltwoo/estep/utils/TipEnum;
    check-cast v0, [Ljava/lang/Enum;
    invoke-static { v0 }, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/utils/TipEnum;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 83
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/enums/EnumEntries<",
      "Lcom/ltwoo/estep/utils/TipEnum;",
      ">;"
    }
  .end annotation
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/utils/TipEnum;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ltwoo/estep/utils/TipEnum;
  .registers 2
    const-class v0, Lcom/ltwoo/estep/utils/TipEnum;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
  .line 86
    check-cast p0, Lcom/ltwoo/estep/utils/TipEnum;
    return-object p0
.end method

.method public static values()[Lcom/ltwoo/estep/utils/TipEnum;
  .registers 1
    sget-object v0, Lcom/ltwoo/estep/utils/TipEnum;->$VALUES:[Lcom/ltwoo/estep/utils/TipEnum;
    invoke-virtual { v0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
  .line 86
    check-cast v0, [Lcom/ltwoo/estep/utils/TipEnum;
    return-object v0
.end method
