.class public final Lcom/ltwoo/estep/api/RequestCode;
.super Ljava/lang/Object;
.source "ApiService.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
  }
  d2 = {
    "Lcom/ltwoo/estep/api/RequestCode;",
    "",
    "<init>",
    "()V",
    "SUCCESS",
    "",
    "ERROR",
    "ERROR_BY_REASON",
    "ERROR_BY_TIMESTAMP",
    "ERROR_BY_FORCE_UPDATE",
    "ERROR_BY_OFFLINE",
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

.field public final static ERROR:I = 500

.field public final static ERROR_BY_FORCE_UPDATE:I = 306

.field public final static ERROR_BY_OFFLINE:I = 307

.field public final static ERROR_BY_REASON:I = 202

.field public final static ERROR_BY_TIMESTAMP:I = 301

.field public final static INSTANCE:Lcom/ltwoo/estep/api/RequestCode;

.field public final static SUCCESS:I = 200

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/api/RequestCode;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/RequestCode;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/api/RequestCode;->INSTANCE:Lcom/ltwoo/estep/api/RequestCode;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
