.class public final Landroidx/window/core/AndroidLogger;
.super Ljava/lang/Object;
.implements Landroidx/window/core/Logger;
.source "SpecificationComputer.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0006H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "Landroidx/window/core/AndroidLogger;",
    "Landroidx/window/core/Logger;",
    "()V",
    "debug",
    "",
    "tag",
    "",
    "message",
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

.field public final static INSTANCE:Landroidx/window/core/AndroidLogger;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Landroidx/window/core/AndroidLogger;
    invoke-direct { v0 }, Landroidx/window/core/AndroidLogger;-><init>()V
    sput-object v0, Landroidx/window/core/AndroidLogger;->INSTANCE:Landroidx/window/core/AndroidLogger;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 177
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public debug(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
    const-string v0, "tag"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "message"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 179
    invoke-static { p1, p2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
