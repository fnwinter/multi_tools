.class public final Lcom/ltwoo/estep/ble/Command_2504_C;
.super Ljava/lang/Object;
.source "Command.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/Command_2504_C;",
    "",
    "<init>",
    "()V",
    "c_2001FF",
    "",
    "getC_2001FF",
    "()Ljava/lang/String;",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/Command_2504_C;

.field private final static c_2001FF:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/Command_2504_C;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/Command_2504_C;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2504_C;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2504_C;
  .line 117
    const-string v0, "2001FF"
    sput-object v0, Lcom/ltwoo/estep/ble/Command_2504_C;->c_2001FF:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 116
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getC_2001FF()Ljava/lang/String;
  .registers 2
  .line 117
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2504_C;->c_2001FF:Ljava/lang/String;
    return-object v0
.end method
