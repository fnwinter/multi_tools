.class public final Lcom/ltwoo/estep/ble/Command_2503_B;
.super Ljava/lang/Object;
.source "Command.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u0014\u0010\n\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007R\u0014\u0010\u000c\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0007R\u0014\u0010\u000e\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0007\u00a8\u0006\u0010"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/Command_2503_B;",
    "",
    "<init>",
    "()V",
    "c_2B00",
    "",
    "getC_2B00",
    "()Ljava/lang/String;",
    "c_2F0101",
    "getC_2F0101",
    "c_2F0102",
    "getC_2F0102",
    "c_2F0100",
    "getC_2F0100",
    "c_2E00",
    "getC_2E00",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;

.field private final static c_2B00:Ljava/lang/String;

.field private final static c_2E00:Ljava/lang/String;

.field private final static c_2F0100:Ljava/lang/String;

.field private final static c_2F0101:Ljava/lang/String;

.field private final static c_2F0102:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/Command_2503_B;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/Command_2503_B;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;
  .line 110
    const-string v0, "2B00"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2B00:Ljava/lang/String;
  .line 111
    const-string v0, "2F0101"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2F0101:Ljava/lang/String;
  .line 112
    const-string v0, "2F0102"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2F0102:Ljava/lang/String;
  .line 113
    const-string v0, "2F0100"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2F0100:Ljava/lang/String;
  .line 114
    const-string v0, "2E00"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2E00:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 109
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getC_2B00()Ljava/lang/String;
  .registers 2
  .line 110
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2B00:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_2E00()Ljava/lang/String;
  .registers 2
  .line 114
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2E00:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_2F0100()Ljava/lang/String;
  .registers 2
  .line 113
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2F0100:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_2F0101()Ljava/lang/String;
  .registers 2
  .line 111
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2F0101:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_2F0102()Ljava/lang/String;
  .registers 2
  .line 112
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->c_2F0102:Ljava/lang/String;
    return-object v0
.end method
