.class public final enum Lio/reactivex/rxjava3/core/BackpressureStrategy;
.super Ljava/lang/Enum;
.source "BackpressureStrategy.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lio/reactivex/rxjava3/core/BackpressureStrategy;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lio/reactivex/rxjava3/core/BackpressureStrategy;

.field public final static enum BUFFER:Lio/reactivex/rxjava3/core/BackpressureStrategy;

.field public final static enum DROP:Lio/reactivex/rxjava3/core/BackpressureStrategy;

.field public final static enum ERROR:Lio/reactivex/rxjava3/core/BackpressureStrategy;

.field public final static enum LATEST:Lio/reactivex/rxjava3/core/BackpressureStrategy;

.field public final static enum MISSING:Lio/reactivex/rxjava3/core/BackpressureStrategy;

.method static constructor <clinit>()V
  .registers 7
  .line 25
    new-instance v0, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    const-string v1, "MISSING"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/core/BackpressureStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lio/reactivex/rxjava3/core/BackpressureStrategy;->MISSING:Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .line 30
    new-instance v1, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    const-string v2, "ERROR"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lio/reactivex/rxjava3/core/BackpressureStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lio/reactivex/rxjava3/core/BackpressureStrategy;->ERROR:Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .line 34
    new-instance v2, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    const-string v3, "BUFFER"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lio/reactivex/rxjava3/core/BackpressureStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lio/reactivex/rxjava3/core/BackpressureStrategy;->BUFFER:Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .line 38
    new-instance v3, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    const-string v4, "DROP"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lio/reactivex/rxjava3/core/BackpressureStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lio/reactivex/rxjava3/core/BackpressureStrategy;->DROP:Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .line 43
    new-instance v4, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    const-string v5, "LATEST"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lio/reactivex/rxjava3/core/BackpressureStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lio/reactivex/rxjava3/core/BackpressureStrategy;->LATEST:Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .line 19
    filled-new-array { v0, v1, v2, v3, v4 }, [Lio/reactivex/rxjava3/core/BackpressureStrategy;
    move-result-object v0
    sput-object v0, Lio/reactivex/rxjava3/core/BackpressureStrategy;->$VALUES:[Lio/reactivex/rxjava3/core/BackpressureStrategy;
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
  .line 19
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 19
    const-class v0, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/core/BackpressureStrategy;
    return-object p0
.end method

.method public static values()[Lio/reactivex/rxjava3/core/BackpressureStrategy;
  .registers 1
  .line 19
    sget-object v0, Lio/reactivex/rxjava3/core/BackpressureStrategy;->$VALUES:[Lio/reactivex/rxjava3/core/BackpressureStrategy;
    invoke-virtual { v0 }, [Lio/reactivex/rxjava3/core/BackpressureStrategy;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lio/reactivex/rxjava3/core/BackpressureStrategy;
    return-object v0
.end method
