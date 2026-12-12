.class public final Lcom/ltwoo/estep/api/exception/ErrorStatus;
.super Ljava/lang/Object;
.source "ErrorStatus.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0010\u0010\u0004\u001a\u00020\u00058\u0006X\u0087D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u00020\u00058\u0006X\u0087D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u00020\u00058\u0006X\u0087D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u00020\u00058\u0006X\u0087D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u00020\u00058\u0006X\u0087D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/api/exception/ErrorStatus;",
    "",
    "<init>",
    "()V",
    "SUCCESS",
    "",
    "UNKNOWN_ERROR",
    "SERVER_ERROR",
    "NETWORK_ERROR",
    "API_ERROR",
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

.field public final static API_ERROR:I

.field public final static INSTANCE:Lcom/ltwoo/estep/api/exception/ErrorStatus;

.field public final static NETWORK_ERROR:I

.field public final static SERVER_ERROR:I

.field public final static SUCCESS:I

.field public final static UNKNOWN_ERROR:I

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/api/exception/ErrorStatus;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/exception/ErrorStatus;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/api/exception/ErrorStatus;->INSTANCE:Lcom/ltwoo/estep/api/exception/ErrorStatus;
    const/16 v0, 1002
  .line 18
    sput v0, Lcom/ltwoo/estep/api/exception/ErrorStatus;->UNKNOWN_ERROR:I
    const/16 v0, 1003
  .line 24
    sput v0, Lcom/ltwoo/estep/api/exception/ErrorStatus;->SERVER_ERROR:I
    const/16 v0, 1004
  .line 30
    sput v0, Lcom/ltwoo/estep/api/exception/ErrorStatus;->NETWORK_ERROR:I
    const/16 v0, 1005
  .line 36
    sput v0, Lcom/ltwoo/estep/api/exception/ErrorStatus;->API_ERROR:I
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
