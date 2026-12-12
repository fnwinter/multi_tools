.class public final enum Lcom/baidu/trace/api/bos/ImageFormat;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/api/bos/ImageFormat;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/api/bos/ImageFormat;

.field public final static enum bmp:Lcom/baidu/trace/api/bos/ImageFormat;

.field public final static enum jpg:Lcom/baidu/trace/api/bos/ImageFormat;

.field public final static enum png:Lcom/baidu/trace/api/bos/ImageFormat;

.field public final static enum webp:Lcom/baidu/trace/api/bos/ImageFormat;

.method static constructor <clinit>()V
  .registers 6
    new-instance v0, Lcom/baidu/trace/api/bos/ImageFormat;
    const-string v1, "jpg"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/api/bos/ImageFormat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/api/bos/ImageFormat;->jpg:Lcom/baidu/trace/api/bos/ImageFormat;
    new-instance v1, Lcom/baidu/trace/api/bos/ImageFormat;
    const-string v2, "png"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/api/bos/ImageFormat;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/api/bos/ImageFormat;->png:Lcom/baidu/trace/api/bos/ImageFormat;
    new-instance v2, Lcom/baidu/trace/api/bos/ImageFormat;
    const-string/jumbo v3, "webp"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/api/bos/ImageFormat;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/api/bos/ImageFormat;->webp:Lcom/baidu/trace/api/bos/ImageFormat;
    new-instance v3, Lcom/baidu/trace/api/bos/ImageFormat;
    const-string v4, "bmp"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/baidu/trace/api/bos/ImageFormat;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/baidu/trace/api/bos/ImageFormat;->bmp:Lcom/baidu/trace/api/bos/ImageFormat;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/baidu/trace/api/bos/ImageFormat;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/api/bos/ImageFormat;->a:[Lcom/baidu/trace/api/bos/ImageFormat;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/bos/ImageFormat;
  .registers 2
    const-class v0, Lcom/baidu/trace/api/bos/ImageFormat;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/api/bos/ImageFormat;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/api/bos/ImageFormat;
  .registers 1
    sget-object v0, Lcom/baidu/trace/api/bos/ImageFormat;->a:[Lcom/baidu/trace/api/bos/ImageFormat;
    invoke-virtual { v0 }, [Lcom/baidu/trace/api/bos/ImageFormat;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/api/bos/ImageFormat;
    return-object v0
.end method
