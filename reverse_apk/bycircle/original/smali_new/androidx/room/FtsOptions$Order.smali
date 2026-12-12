.class public final enum Landroidx/room/FtsOptions$Order;
.super Ljava/lang/Enum;
.source "FtsOptions.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/FtsOptions;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "Order"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Landroidx/room/FtsOptions$Order;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Landroidx/room/FtsOptions$Order;

.field public final static enum ASC:Landroidx/room/FtsOptions$Order;

.field public final static enum DESC:Landroidx/room/FtsOptions$Order;

.method static constructor <clinit>()V
  .registers 4
  .line 84
    new-instance v0, Landroidx/room/FtsOptions$Order;
    const-string v1, "ASC"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroidx/room/FtsOptions$Order;-><init>(Ljava/lang/String;I)V
    sput-object v0, Landroidx/room/FtsOptions$Order;->ASC:Landroidx/room/FtsOptions$Order;
  .line 91
    new-instance v1, Landroidx/room/FtsOptions$Order;
    const-string v2, "DESC"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Landroidx/room/FtsOptions$Order;-><init>(Ljava/lang/String;I)V
    sput-object v1, Landroidx/room/FtsOptions$Order;->DESC:Landroidx/room/FtsOptions$Order;
  .line 78
    filled-new-array { v0, v1 }, [Landroidx/room/FtsOptions$Order;
    move-result-object v0
    sput-object v0, Landroidx/room/FtsOptions$Order;->$VALUES:[Landroidx/room/FtsOptions$Order;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 78
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/room/FtsOptions$Order;
  .registers 2
  .line 78
    const-class v0, Landroidx/room/FtsOptions$Order;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Landroidx/room/FtsOptions$Order;
    return-object p0
.end method

.method public static values()[Landroidx/room/FtsOptions$Order;
  .registers 1
  .line 78
    sget-object v0, Landroidx/room/FtsOptions$Order;->$VALUES:[Landroidx/room/FtsOptions$Order;
    invoke-virtual { v0 }, [Landroidx/room/FtsOptions$Order;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroidx/room/FtsOptions$Order;
    return-object v0
.end method
