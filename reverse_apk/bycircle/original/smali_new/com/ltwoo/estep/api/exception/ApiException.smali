.class public final Lcom/ltwoo/estep/api/exception/ApiException;
.super Ljava/lang/RuntimeException;
.source "ApiException.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0018\u00002\u00060\u0001j\u0002`\u0002B\u0019\u0008\u0016\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008B\u0011\u0008\u0016\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u0007\u0010\u000bR\u0012\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u000c\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/ltwoo/estep/api/exception/ApiException;",
    "Ljava/lang/RuntimeException;",
    "Lkotlin/RuntimeException;",
    "throwable",
    "",
    "code",
    "",
    "<init>",
    "(Ljava/lang/Throwable;I)V",
    "message",
    "",
    "(Ljava/lang/String;)V",
    "Ljava/lang/Integer;",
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

.field private code:Ljava/lang/Integer;

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const-string v0, "message"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 16
    new-instance v0, Ljava/lang/Throwable;
    invoke-direct { v0, p1 }, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;I)V
  .registers 4
    const-string/jumbo v0, "throwable"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 12
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
  .line 13
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/api/exception/ApiException;->code:Ljava/lang/Integer;
    return-void
.end method
