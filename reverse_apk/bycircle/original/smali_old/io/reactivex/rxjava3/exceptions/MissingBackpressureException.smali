.class public final Lio/reactivex/rxjava3/exceptions/MissingBackpressureException;
.super Ljava/lang/RuntimeException;
.source "MissingBackpressureException.java"

.field private final static serialVersionUID:J = 8517344746016032542L

.method public constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Ljava/lang/RuntimeException;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    return-void
.end method
