.class public final enum Lcom/liulishuo/okdownload/core/cause/EndCause;
.super Ljava/lang/Enum;
.source "EndCause.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/liulishuo/okdownload/core/cause/EndCause;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/liulishuo/okdownload/core/cause/EndCause;

.field public final static enum CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;

.field public final static enum COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;

.field public final static enum ERROR:Lcom/liulishuo/okdownload/core/cause/EndCause;

.field public final static enum FILE_BUSY:Lcom/liulishuo/okdownload/core/cause/EndCause;

.field public final static enum PRE_ALLOCATE_FAILED:Lcom/liulishuo/okdownload/core/cause/EndCause;

.field public final static enum SAME_TASK_BUSY:Lcom/liulishuo/okdownload/core/cause/EndCause;

.method static constructor <clinit>()V
  .registers 8
  .line 20
    new-instance v0, Lcom/liulishuo/okdownload/core/cause/EndCause;
    const-string v1, "COMPLETED"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/liulishuo/okdownload/core/cause/EndCause;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 21
    new-instance v1, Lcom/liulishuo/okdownload/core/cause/EndCause;
    const-string v2, "ERROR"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/liulishuo/okdownload/core/cause/EndCause;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/liulishuo/okdownload/core/cause/EndCause;->ERROR:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 22
    new-instance v2, Lcom/liulishuo/okdownload/core/cause/EndCause;
    const-string v3, "CANCELED"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/liulishuo/okdownload/core/cause/EndCause;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/liulishuo/okdownload/core/cause/EndCause;->CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 23
    new-instance v3, Lcom/liulishuo/okdownload/core/cause/EndCause;
    const-string v4, "FILE_BUSY"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/liulishuo/okdownload/core/cause/EndCause;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/liulishuo/okdownload/core/cause/EndCause;->FILE_BUSY:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 24
    new-instance v4, Lcom/liulishuo/okdownload/core/cause/EndCause;
    const-string v5, "SAME_TASK_BUSY"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/liulishuo/okdownload/core/cause/EndCause;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/liulishuo/okdownload/core/cause/EndCause;->SAME_TASK_BUSY:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 25
    new-instance v5, Lcom/liulishuo/okdownload/core/cause/EndCause;
    const-string v6, "PRE_ALLOCATE_FAILED"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/liulishuo/okdownload/core/cause/EndCause;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/liulishuo/okdownload/core/cause/EndCause;->PRE_ALLOCATE_FAILED:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 19
    filled-new-array/range { v0 .. v5 }, [Lcom/liulishuo/okdownload/core/cause/EndCause;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/core/cause/EndCause;->$VALUES:[Lcom/liulishuo/okdownload/core/cause/EndCause;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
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

.method public static valueOf(Ljava/lang/String;)Lcom/liulishuo/okdownload/core/cause/EndCause;
  .registers 2
  .line 19
    const-class v0, Lcom/liulishuo/okdownload/core/cause/EndCause;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/liulishuo/okdownload/core/cause/EndCause;
    return-object p0
.end method

.method public static values()[Lcom/liulishuo/okdownload/core/cause/EndCause;
  .registers 1
  .line 19
    sget-object v0, Lcom/liulishuo/okdownload/core/cause/EndCause;->$VALUES:[Lcom/liulishuo/okdownload/core/cause/EndCause;
    invoke-virtual { v0 }, [Lcom/liulishuo/okdownload/core/cause/EndCause;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/liulishuo/okdownload/core/cause/EndCause;
    return-object v0
.end method
