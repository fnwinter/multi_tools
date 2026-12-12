.class public final Landroidx/window/core/WindowStrictModeException;
.super Ljava/lang/Exception;
.source "SpecificationComputer.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u00060\u0001j\u0002`\u0002B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005\u00a8\u0006\u0006"
  }
  d2 = {
    "Landroidx/window/core/WindowStrictModeException;",
    "Ljava/lang/Exception;",
    "Lkotlin/Exception;",
    "message",
    "",
    "(Ljava/lang/String;)V",
    "window_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const-string v0, "message"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 28
    invoke-direct { p0, p1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    return-void
.end method
