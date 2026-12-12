.class public final enum Lcom/previewlibrary/wight/SmoothImageView$Status;
.super Ljava/lang/Enum;
.source "SmoothImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/previewlibrary/wight/SmoothImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "Status"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/previewlibrary/wight/SmoothImageView$Status;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/previewlibrary/wight/SmoothImageView$Status;

.field public final static enum STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;

.field public final static enum STATE_MOVE:Lcom/previewlibrary/wight/SmoothImageView$Status;

.field public final static enum STATE_NORMAL:Lcom/previewlibrary/wight/SmoothImageView$Status;

.field public final static enum STATE_OUT:Lcom/previewlibrary/wight/SmoothImageView$Status;

.method static constructor <clinit>()V
  .registers 6
  .line 36
    new-instance v0, Lcom/previewlibrary/wight/SmoothImageView$Status;
    const-string v1, "STATE_NORMAL"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/previewlibrary/wight/SmoothImageView$Status;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_NORMAL:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 37
    new-instance v1, Lcom/previewlibrary/wight/SmoothImageView$Status;
    const-string v2, "STATE_IN"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/previewlibrary/wight/SmoothImageView$Status;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 38
    new-instance v2, Lcom/previewlibrary/wight/SmoothImageView$Status;
    const-string v3, "STATE_OUT"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/previewlibrary/wight/SmoothImageView$Status;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_OUT:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 39
    new-instance v3, Lcom/previewlibrary/wight/SmoothImageView$Status;
    const-string v4, "STATE_MOVE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/previewlibrary/wight/SmoothImageView$Status;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_MOVE:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 35
    filled-new-array { v0, v1, v2, v3 }, [Lcom/previewlibrary/wight/SmoothImageView$Status;
    move-result-object v0
    sput-object v0, Lcom/previewlibrary/wight/SmoothImageView$Status;->$VALUES:[Lcom/previewlibrary/wight/SmoothImageView$Status;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 35
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/previewlibrary/wight/SmoothImageView$Status;
  .registers 2
  .line 35
    const-class v0, Lcom/previewlibrary/wight/SmoothImageView$Status;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/previewlibrary/wight/SmoothImageView$Status;
    return-object p0
.end method

.method public static values()[Lcom/previewlibrary/wight/SmoothImageView$Status;
  .registers 1
  .line 35
    sget-object v0, Lcom/previewlibrary/wight/SmoothImageView$Status;->$VALUES:[Lcom/previewlibrary/wight/SmoothImageView$Status;
    invoke-virtual { v0 }, [Lcom/previewlibrary/wight/SmoothImageView$Status;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/previewlibrary/wight/SmoothImageView$Status;
    return-object v0
.end method
