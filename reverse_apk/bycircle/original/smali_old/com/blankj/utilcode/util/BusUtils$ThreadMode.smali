.class public final enum Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
.super Ljava/lang/Enum;
.source "BusUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/BusUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "ThreadMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/blankj/utilcode/util/BusUtils$ThreadMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.field public final static enum CACHED:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.field public final static enum CPU:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.field public final static enum IO:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.field public final static enum MAIN:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.field public final static enum POSTING:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.field public final static enum SINGLE:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;

.method static constructor <clinit>()V
  .registers 8
  .line 441
    new-instance v0, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    const-string v1, "MAIN"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->MAIN:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    new-instance v1, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    const-string v2, "IO"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->IO:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    new-instance v2, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    const-string v3, "CPU"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->CPU:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    new-instance v3, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    const-string v4, "CACHED"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->CACHED:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    new-instance v4, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    const-string v5, "SINGLE"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->SINGLE:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    new-instance v5, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    const-string v6, "POSTING"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->POSTING:Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
  .line 440
    filled-new-array/range { v0 .. v5 }, [Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->$VALUES:[Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 440
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
  .registers 2
  .line 440
    const-class v0, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    return-object p0
.end method

.method public static values()[Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
  .registers 1
  .line 440
    sget-object v0, Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->$VALUES:[Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    invoke-virtual { v0 }, [Lcom/blankj/utilcode/util/BusUtils$ThreadMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/blankj/utilcode/util/BusUtils$ThreadMode;
    return-object v0
.end method
