.class public final enum Lcom/liulishuo/okdownload/StatusUtil$Status;
.super Ljava/lang/Enum;
.source "StatusUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/StatusUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "Status"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/liulishuo/okdownload/StatusUtil$Status;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/liulishuo/okdownload/StatusUtil$Status;

.field public final static enum COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;

.field public final static enum IDLE:Lcom/liulishuo/okdownload/StatusUtil$Status;

.field public final static enum PENDING:Lcom/liulishuo/okdownload/StatusUtil$Status;

.field public final static enum RUNNING:Lcom/liulishuo/okdownload/StatusUtil$Status;

.field public final static enum UNKNOWN:Lcom/liulishuo/okdownload/StatusUtil$Status;

.method static constructor <clinit>()V
  .registers 7
  .line 120
    new-instance v0, Lcom/liulishuo/okdownload/StatusUtil$Status;
    const-string v1, "PENDING"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/liulishuo/okdownload/StatusUtil$Status;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/liulishuo/okdownload/StatusUtil$Status;->PENDING:Lcom/liulishuo/okdownload/StatusUtil$Status;
  .line 121
    new-instance v1, Lcom/liulishuo/okdownload/StatusUtil$Status;
    const-string v2, "RUNNING"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/liulishuo/okdownload/StatusUtil$Status;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/liulishuo/okdownload/StatusUtil$Status;->RUNNING:Lcom/liulishuo/okdownload/StatusUtil$Status;
  .line 122
    new-instance v2, Lcom/liulishuo/okdownload/StatusUtil$Status;
    const-string v3, "COMPLETED"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/liulishuo/okdownload/StatusUtil$Status;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
  .line 123
    new-instance v3, Lcom/liulishuo/okdownload/StatusUtil$Status;
    const-string v4, "IDLE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/liulishuo/okdownload/StatusUtil$Status;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/liulishuo/okdownload/StatusUtil$Status;->IDLE:Lcom/liulishuo/okdownload/StatusUtil$Status;
  .line 125
    new-instance v4, Lcom/liulishuo/okdownload/StatusUtil$Status;
    const-string v5, "UNKNOWN"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/liulishuo/okdownload/StatusUtil$Status;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/liulishuo/okdownload/StatusUtil$Status;->UNKNOWN:Lcom/liulishuo/okdownload/StatusUtil$Status;
  .line 119
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/liulishuo/okdownload/StatusUtil$Status;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/StatusUtil$Status;->$VALUES:[Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 119
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/liulishuo/okdownload/StatusUtil$Status;
  .registers 2
  .line 119
    const-class v0, Lcom/liulishuo/okdownload/StatusUtil$Status;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
.end method

.method public static values()[Lcom/liulishuo/okdownload/StatusUtil$Status;
  .registers 1
  .line 119
    sget-object v0, Lcom/liulishuo/okdownload/StatusUtil$Status;->$VALUES:[Lcom/liulishuo/okdownload/StatusUtil$Status;
    invoke-virtual { v0 }, [Lcom/liulishuo/okdownload/StatusUtil$Status;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object v0
.end method
