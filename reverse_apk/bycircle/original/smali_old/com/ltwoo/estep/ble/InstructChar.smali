.class public final Lcom/ltwoo/estep/ble/InstructChar;
.super Ljava/lang/Object;
.source "InstructChar.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0018\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\rR\u001a\u0010\u000e\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0007\"\u0004\u0008\u0010\u0010\rR\u001a\u0010\u0011\u001a\u00020\u00058FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0012\u0010\u0003\u001a\u0004\u0008\u0013\u0010\u0007R\u001a\u0010\u0014\u001a\u00020\u00058FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0015\u0010\u0003\u001a\u0004\u0008\u0016\u0010\u0007R\u001a\u0010\u0017\u001a\u00020\u00058FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0018\u0010\u0003\u001a\u0004\u0008\u0019\u0010\u0007R\u001a\u0010\u001a\u001a\u00020\u00058FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u001b\u0010\u0003\u001a\u0004\u0008\u001c\u0010\u0007\u00a8\u0006\u001d"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/InstructChar;",
    "",
    "<init>",
    "()V",
    "SEND_FLAG",
    "",
    "getSEND_FLAG",
    "()Ljava/lang/String;",
    "ANSWER_FLAG",
    "getANSWER_FLAG",
    "CHAR_DEVICE_ID",
    "getCHAR_DEVICE_ID",
    "setCHAR_DEVICE_ID",
    "(Ljava/lang/String;)V",
    "SEND_PASSWORD",
    "getSEND_PASSWORD",
    "setSEND_PASSWORD",
    "SEND_HEAD",
    "getSEND_HEAD$annotations",
    "getSEND_HEAD",
    "SEND_HEAD_2501",
    "getSEND_HEAD_2501$annotations",
    "getSEND_HEAD_2501",
    "ANSWER_HEAD",
    "getANSWER_HEAD$annotations",
    "getANSWER_HEAD",
    "ANSWER_HEAD_2501",
    "getANSWER_HEAD_2501$annotations",
    "getANSWER_HEAD_2501",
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

.field private final static ANSWER_FLAG:Ljava/lang/String;

.field private static CHAR_DEVICE_ID:Ljava/lang/String;

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;

.field private final static SEND_FLAG:Ljava/lang/String;

.field private static SEND_PASSWORD:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/InstructChar;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/InstructChar;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
  .line 4
    const-string v0, "A5"
    sput-object v0, Lcom/ltwoo/estep/ble/InstructChar;->SEND_FLAG:Ljava/lang/String;
  .line 5
    const-string v0, "5A"
    sput-object v0, Lcom/ltwoo/estep/ble/InstructChar;->ANSWER_FLAG:Ljava/lang/String;
  .line 6
    const-string v0, "464646"
    sput-object v0, Lcom/ltwoo/estep/ble/InstructChar;->CHAR_DEVICE_ID:Ljava/lang/String;
  .line 7
    const-string v0, "303030"
    sput-object v0, Lcom/ltwoo/estep/ble/InstructChar;->SEND_PASSWORD:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static getANSWER_HEAD()Ljava/lang/String;
  .registers 3
  .line 24
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->ANSWER_FLAG:Ljava/lang/String;
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->CHAR_DEVICE_ID:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getANSWER_HEAD$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getANSWER_HEAD_2501()Ljava/lang/String;
  .registers 1
  .line 29
    const-string v0, "464646"
    return-object v0
.end method

.method public static synthetic getANSWER_HEAD_2501$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getSEND_HEAD()Ljava/lang/String;
  .registers 3
  .line 12
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->SEND_FLAG:Ljava/lang/String;
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->CHAR_DEVICE_ID:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getSEND_HEAD$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getSEND_HEAD_2501()Ljava/lang/String;
  .registers 4
  .line 18
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->SEND_FLAG:Ljava/lang/String;
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->SEND_PASSWORD:Ljava/lang/String;
    sget-object v2, Lcom/ltwoo/estep/ble/InstructChar;->CHAR_DEVICE_ID:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getSEND_HEAD_2501$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final getANSWER_FLAG()Ljava/lang/String;
  .registers 2
  .line 5
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->ANSWER_FLAG:Ljava/lang/String;
    return-object v0
.end method

.method public final getCHAR_DEVICE_ID()Ljava/lang/String;
  .registers 2
  .line 6
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->CHAR_DEVICE_ID:Ljava/lang/String;
    return-object v0
.end method

.method public final getSEND_FLAG()Ljava/lang/String;
  .registers 2
  .line 4
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->SEND_FLAG:Ljava/lang/String;
    return-object v0
.end method

.method public final getSEND_PASSWORD()Ljava/lang/String;
  .registers 2
  .line 7
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->SEND_PASSWORD:Ljava/lang/String;
    return-object v0
.end method

.method public final setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 6
    sput-object p1, Lcom/ltwoo/estep/ble/InstructChar;->CHAR_DEVICE_ID:Ljava/lang/String;
    return-void
.end method

.method public final setSEND_PASSWORD(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 7
    sput-object p1, Lcom/ltwoo/estep/ble/InstructChar;->SEND_PASSWORD:Ljava/lang/String;
    return-void
.end method
