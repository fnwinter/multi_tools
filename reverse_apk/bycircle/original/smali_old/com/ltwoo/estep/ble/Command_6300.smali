.class public final Lcom/ltwoo/estep/ble/Command_6300;
.super Ljava/lang/Object;
.source "Command.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000f\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0014\u0010\u0008\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u0014\u0010\n\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007R\u0014\u0010\u000c\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0007R\u0014\u0010\u000e\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0007R\u0014\u0010\u0010\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007R\u0014\u0010\u0012\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0007\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/Command_6300;",
    "",
    "<init>",
    "()V",
    "c_gp",
    "",
    "getC_gp",
    "()Ljava/lang/String;",
    "c_gv",
    "getC_gv",
    "c_gs",
    "getC_gs",
    "c_gb",
    "getC_gb",
    "c_ca",
    "getC_ca",
    "c_cg",
    "getC_cg",
    "c_cr",
    "getC_cr",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/Command_6300;

.field private final static c_ca:Ljava/lang/String;

.field private final static c_cg:Ljava/lang/String;

.field private final static c_cr:Ljava/lang/String;

.field private final static c_gb:Ljava/lang/String;

.field private final static c_gp:Ljava/lang/String;

.field private final static c_gs:Ljava/lang/String;

.field private final static c_gv:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/Command_6300;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/Command_6300;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->INSTANCE:Lcom/ltwoo/estep/ble/Command_6300;
  .line 105
    const-string v0, "gp"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gp:Ljava/lang/String;
  .line 106
    const-string v0, "gv"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gv:Ljava/lang/String;
  .line 107
    const-string v0, "gs"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gs:Ljava/lang/String;
  .line 108
    const-string v0, "gb"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gb:Ljava/lang/String;
  .line 109
    const-string v0, "ca"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_ca:Ljava/lang/String;
  .line 110
    const-string v0, "cg"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_cg:Ljava/lang/String;
  .line 111
    const-string v0, "cr"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_cr:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 104
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getC_ca()Ljava/lang/String;
  .registers 2
  .line 109
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_ca:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_cg()Ljava/lang/String;
  .registers 2
  .line 110
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_cg:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_cr()Ljava/lang/String;
  .registers 2
  .line 111
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_cr:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_gb()Ljava/lang/String;
  .registers 2
  .line 108
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gb:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_gp()Ljava/lang/String;
  .registers 2
  .line 105
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gp:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_gs()Ljava/lang/String;
  .registers 2
  .line 107
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gs:Ljava/lang/String;
    return-object v0
.end method

.method public final getC_gv()Ljava/lang/String;
  .registers 2
  .line 106
    sget-object v0, Lcom/ltwoo/estep/ble/Command_6300;->c_gv:Ljava/lang/String;
    return-object v0
.end method
