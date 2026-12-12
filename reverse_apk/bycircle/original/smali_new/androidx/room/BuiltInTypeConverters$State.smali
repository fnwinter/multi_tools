.class public final enum Landroidx/room/BuiltInTypeConverters$State;
.super Ljava/lang/Enum;
.source "BuiltInTypeConverters.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/BuiltInTypeConverters;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "State"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Landroidx/room/BuiltInTypeConverters$State;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Landroidx/room/BuiltInTypeConverters$State;

.field public final static enum DISABLED:Landroidx/room/BuiltInTypeConverters$State;

.field public final static enum ENABLED:Landroidx/room/BuiltInTypeConverters$State;

.field public final static enum INHERITED:Landroidx/room/BuiltInTypeConverters$State;

.method static constructor <clinit>()V
  .registers 5
  .line 62
    new-instance v0, Landroidx/room/BuiltInTypeConverters$State;
    const-string v1, "ENABLED"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroidx/room/BuiltInTypeConverters$State;-><init>(Ljava/lang/String;I)V
    sput-object v0, Landroidx/room/BuiltInTypeConverters$State;->ENABLED:Landroidx/room/BuiltInTypeConverters$State;
  .line 66
    new-instance v1, Landroidx/room/BuiltInTypeConverters$State;
    const-string v2, "DISABLED"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Landroidx/room/BuiltInTypeConverters$State;-><init>(Ljava/lang/String;I)V
    sput-object v1, Landroidx/room/BuiltInTypeConverters$State;->DISABLED:Landroidx/room/BuiltInTypeConverters$State;
  .line 72
    new-instance v2, Landroidx/room/BuiltInTypeConverters$State;
    const-string v3, "INHERITED"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Landroidx/room/BuiltInTypeConverters$State;-><init>(Ljava/lang/String;I)V
    sput-object v2, Landroidx/room/BuiltInTypeConverters$State;->INHERITED:Landroidx/room/BuiltInTypeConverters$State;
  .line 58
    filled-new-array { v0, v1, v2 }, [Landroidx/room/BuiltInTypeConverters$State;
    move-result-object v0
    sput-object v0, Landroidx/room/BuiltInTypeConverters$State;->$VALUES:[Landroidx/room/BuiltInTypeConverters$State;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 58
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/room/BuiltInTypeConverters$State;
  .registers 2
  .line 58
    const-class v0, Landroidx/room/BuiltInTypeConverters$State;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Landroidx/room/BuiltInTypeConverters$State;
    return-object p0
.end method

.method public static values()[Landroidx/room/BuiltInTypeConverters$State;
  .registers 1
  .line 58
    sget-object v0, Landroidx/room/BuiltInTypeConverters$State;->$VALUES:[Landroidx/room/BuiltInTypeConverters$State;
    invoke-virtual { v0 }, [Landroidx/room/BuiltInTypeConverters$State;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroidx/room/BuiltInTypeConverters$State;
    return-object v0
.end method
