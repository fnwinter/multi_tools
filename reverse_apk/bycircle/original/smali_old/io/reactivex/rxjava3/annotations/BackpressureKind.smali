.class public final enum Lio/reactivex/rxjava3/annotations/BackpressureKind;
.super Ljava/lang/Enum;
.source "BackpressureKind.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lio/reactivex/rxjava3/annotations/BackpressureKind;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lio/reactivex/rxjava3/annotations/BackpressureKind;

.field public final static enum ERROR:Lio/reactivex/rxjava3/annotations/BackpressureKind;

.field public final static enum FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;

.field public final static enum NONE:Lio/reactivex/rxjava3/annotations/BackpressureKind;

.field public final static enum PASS_THROUGH:Lio/reactivex/rxjava3/annotations/BackpressureKind;

.field public final static enum SPECIAL:Lio/reactivex/rxjava3/annotations/BackpressureKind;

.field public final static enum UNBOUNDED_IN:Lio/reactivex/rxjava3/annotations/BackpressureKind;

.method static constructor <clinit>()V
  .registers 8
  .line 24
    new-instance v0, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    const-string v1, "PASS_THROUGH"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lio/reactivex/rxjava3/annotations/BackpressureKind;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lio/reactivex/rxjava3/annotations/BackpressureKind;->PASS_THROUGH:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .line 29
    new-instance v1, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    const-string v2, "FULL"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lio/reactivex/rxjava3/annotations/BackpressureKind;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lio/reactivex/rxjava3/annotations/BackpressureKind;->FULL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .line 33
    new-instance v2, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    const-string v3, "SPECIAL"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lio/reactivex/rxjava3/annotations/BackpressureKind;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lio/reactivex/rxjava3/annotations/BackpressureKind;->SPECIAL:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .line 38
    new-instance v3, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    const-string v4, "UNBOUNDED_IN"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lio/reactivex/rxjava3/annotations/BackpressureKind;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lio/reactivex/rxjava3/annotations/BackpressureKind;->UNBOUNDED_IN:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .line 43
    new-instance v4, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    const-string v5, "ERROR"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lio/reactivex/rxjava3/annotations/BackpressureKind;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lio/reactivex/rxjava3/annotations/BackpressureKind;->ERROR:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .line 47
    new-instance v5, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    const-string v6, "NONE"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lio/reactivex/rxjava3/annotations/BackpressureKind;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lio/reactivex/rxjava3/annotations/BackpressureKind;->NONE:Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .line 20
    filled-new-array/range { v0 .. v5 }, [Lio/reactivex/rxjava3/annotations/BackpressureKind;
    move-result-object v0
    sput-object v0, Lio/reactivex/rxjava3/annotations/BackpressureKind;->$VALUES:[Lio/reactivex/rxjava3/annotations/BackpressureKind;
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
  .line 20
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 20
    const-class v0, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/annotations/BackpressureKind;
    return-object p0
.end method

.method public static values()[Lio/reactivex/rxjava3/annotations/BackpressureKind;
  .registers 1
  .line 20
    sget-object v0, Lio/reactivex/rxjava3/annotations/BackpressureKind;->$VALUES:[Lio/reactivex/rxjava3/annotations/BackpressureKind;
    invoke-virtual { v0 }, [Lio/reactivex/rxjava3/annotations/BackpressureKind;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lio/reactivex/rxjava3/annotations/BackpressureKind;
    return-object v0
.end method
