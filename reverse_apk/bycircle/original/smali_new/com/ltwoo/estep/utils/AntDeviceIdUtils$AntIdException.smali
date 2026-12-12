.class public final Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;
.super Ljava/lang/IllegalArgumentException;
.source "AntDeviceIdUtils.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/utils/AntDeviceIdUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "AntIdException"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0018\u00002\u00060\u0001j\u0002`\u0002B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0007"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;",
    "Ljava/lang/IllegalArgumentException;",
    "Lkotlin/IllegalArgumentException;",
    "message",
    "",
    "<init>",
    "(Ljava/lang/String;)V",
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

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const-string v0, "message"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 10
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    return-void
.end method
