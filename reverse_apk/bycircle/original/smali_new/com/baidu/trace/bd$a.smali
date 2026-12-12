.class final enum Lcom/baidu/trace/bd$a;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/bd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16408
  name = "a"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/bd$a;",
    ">;"
  }
.end annotation

.field public final static enum a:Lcom/baidu/trace/bd$a;

.field public final static enum b:Lcom/baidu/trace/bd$a;

.field public final static enum c:Lcom/baidu/trace/bd$a;

.field public final static enum d:Lcom/baidu/trace/bd$a;

.field public final static enum e:Lcom/baidu/trace/bd$a;

.field private final static synthetic g:[Lcom/baidu/trace/bd$a;

.field private f:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 8
    new-instance v0, Lcom/baidu/trace/bd$a;
    const/4 v1, 0
    const-string v2, "armeabi"
    const-string v3, "ARMEABI"
    invoke-direct { v0, v3, v1, v2 }, Lcom/baidu/trace/bd$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/baidu/trace/bd$a;->a:Lcom/baidu/trace/bd$a;
    new-instance v1, Lcom/baidu/trace/bd$a;
    const/4 v2, 1
    const-string v3, "armeabi-v7a"
    const-string v4, "ARMV7"
    invoke-direct { v1, v4, v2, v3 }, Lcom/baidu/trace/bd$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/baidu/trace/bd$a;->b:Lcom/baidu/trace/bd$a;
    new-instance v2, Lcom/baidu/trace/bd$a;
    const/4 v3, 2
    const-string v4, "arm64-v8a"
    const-string v5, "ARM64"
    invoke-direct { v2, v5, v3, v4 }, Lcom/baidu/trace/bd$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/baidu/trace/bd$a;->c:Lcom/baidu/trace/bd$a;
    new-instance v3, Lcom/baidu/trace/bd$a;
    const/4 v4, 3
    const-string/jumbo v5, "x86"
    const-string v6, "X86"
    invoke-direct { v3, v6, v4, v5 }, Lcom/baidu/trace/bd$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v3, Lcom/baidu/trace/bd$a;->d:Lcom/baidu/trace/bd$a;
    new-instance v4, Lcom/baidu/trace/bd$a;
    const/4 v5, 4
    const-string/jumbo v6, "x86_64"
    const-string v7, "X86_64"
    invoke-direct { v4, v7, v5, v6 }, Lcom/baidu/trace/bd$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v4, Lcom/baidu/trace/bd$a;->e:Lcom/baidu/trace/bd$a;
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/baidu/trace/bd$a;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/bd$a;->g:[Lcom/baidu/trace/bd$a;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    iput-object p3, p0, Lcom/baidu/trace/bd$a;->f:Ljava/lang/String;
    return-void
.end method

.method public static a()[Lcom/baidu/trace/bd$a;
  .registers 1
    sget-object v0, Lcom/baidu/trace/bd$a;->g:[Lcom/baidu/trace/bd$a;
    invoke-virtual { v0 }, [Lcom/baidu/trace/bd$a;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/bd$a;
    return-object v0
.end method

.method public final b()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/bd$a;->f:Ljava/lang/String;
    return-object v0
.end method
