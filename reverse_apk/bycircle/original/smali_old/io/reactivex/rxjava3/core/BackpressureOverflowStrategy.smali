.class public final enum Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
.super Ljava/lang/Enum;
.source "BackpressureOverflowStrategy.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;

.field public final static enum DROP_LATEST:Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;

.field public final static enum DROP_OLDEST:Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;

.field public final static enum ERROR:Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;

.method static constructor <clinit>()V
  .registers 5
  .line 26
    new-instance v0, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    const-string v1, "ERROR"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;->ERROR:Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
  .line 28
    new-instance v1, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    const-string v2, "DROP_OLDEST"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;->DROP_OLDEST:Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
  .line 30
    new-instance v2, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    const-string v3, "DROP_LATEST"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;->DROP_LATEST:Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
  .line 21
    filled-new-array { v0, v1, v2 }, [Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    move-result-object v0
    sput-object v0, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;->$VALUES:[Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "$enum$name",
      "$enum$ordinal"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 21
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 21
    const-class v0, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    return-object p0
.end method

.method public static values()[Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
  .registers 1
  .line 21
    sget-object v0, Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;->$VALUES:[Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    invoke-virtual { v0 }, [Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lio/reactivex/rxjava3/core/BackpressureOverflowStrategy;
    return-object v0
.end method
