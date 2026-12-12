.class public final enum Lcom/lxj/xpopup/enums/LayoutStatus;
.super Ljava/lang/Enum;
.source "LayoutStatus.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/lxj/xpopup/enums/LayoutStatus;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/lxj/xpopup/enums/LayoutStatus;

.field public final static enum Close:Lcom/lxj/xpopup/enums/LayoutStatus;

.field public final static enum Closing:Lcom/lxj/xpopup/enums/LayoutStatus;

.field public final static enum Open:Lcom/lxj/xpopup/enums/LayoutStatus;

.field public final static enum Opening:Lcom/lxj/xpopup/enums/LayoutStatus;

.method static constructor <clinit>()V
  .registers 6
  .line 8
    new-instance v0, Lcom/lxj/xpopup/enums/LayoutStatus;
    const-string v1, "Open"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->Open:Lcom/lxj/xpopup/enums/LayoutStatus;
    new-instance v1, Lcom/lxj/xpopup/enums/LayoutStatus;
    const-string v2, "Close"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/lxj/xpopup/enums/LayoutStatus;->Close:Lcom/lxj/xpopup/enums/LayoutStatus;
    new-instance v2, Lcom/lxj/xpopup/enums/LayoutStatus;
    const-string v3, "Opening"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/lxj/xpopup/enums/LayoutStatus;->Opening:Lcom/lxj/xpopup/enums/LayoutStatus;
    new-instance v3, Lcom/lxj/xpopup/enums/LayoutStatus;
    const-string v4, "Closing"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/lxj/xpopup/enums/LayoutStatus;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/lxj/xpopup/enums/LayoutStatus;->Closing:Lcom/lxj/xpopup/enums/LayoutStatus;
  .line 7
    filled-new-array { v0, v1, v2, v3 }, [Lcom/lxj/xpopup/enums/LayoutStatus;
    move-result-object v0
    sput-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->$VALUES:[Lcom/lxj/xpopup/enums/LayoutStatus;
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
  .line 7
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/enums/LayoutStatus;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 7
    const-class v0, Lcom/lxj/xpopup/enums/LayoutStatus;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/lxj/xpopup/enums/LayoutStatus;
    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/enums/LayoutStatus;
  .registers 1
  .line 7
    sget-object v0, Lcom/lxj/xpopup/enums/LayoutStatus;->$VALUES:[Lcom/lxj/xpopup/enums/LayoutStatus;
    invoke-virtual { v0 }, [Lcom/lxj/xpopup/enums/LayoutStatus;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/lxj/xpopup/enums/LayoutStatus;
    return-object v0
.end method
