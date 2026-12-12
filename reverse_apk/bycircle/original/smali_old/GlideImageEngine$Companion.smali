.class public final LGlideImageEngine$Companion;
.super Ljava/lang/Object;
.source "GlideImageEngine.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = LGlideImageEngine;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0007"
  }
  d2 = {
    "LGlideImageEngine$Companion;",
    "",
    "<init>",
    "()V",
    "instance",
    "LGlideImageEngine;",
    "createGlideEngine",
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

.method private constructor <init>()V
  .registers 1
  .line 89
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, LGlideImageEngine$Companion;-><init>()V
    return-void
.end method

.method public final createGlideEngine()LGlideImageEngine;
  .catchall { :L0 .. :L2 } :L3
  .registers 3
  .line 92
    invoke-static { }, LGlideImageEngine;->access$getInstance$cp()LGlideImageEngine;
    move-result-object v0
    if-nez v0, :L4
  .line 93
    const-class v0, LGlideImageEngine;
    monitor-enter v0
  :L0
  .line 94
    invoke-static { }, LGlideImageEngine;->access$getInstance$cp()LGlideImageEngine;
    move-result-object v1
    if-nez v1, :L1
  .line 95
    sget-object v1, LGlideImageEngine;->Companion:LGlideImageEngine$Companion;
    new-instance v1, LGlideImageEngine;
    invoke-direct { v1 }, LGlideImageEngine;-><init>()V
    invoke-static { v1 }, LGlideImageEngine;->access$setInstance$cp(LGlideImageEngine;)V
  :L1
  .line 97
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
  :L2
  .line 93
    monitor-exit v0
    goto :L4
  :L3
    move-exception v1
    monitor-exit v0
    throw v1
  :L4
  .line 99
    invoke-static { }, LGlideImageEngine;->access$getInstance$cp()LGlideImageEngine;
    move-result-object v0
    return-object v0
.end method
