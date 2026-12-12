.class public final enum Lcom/bumptech/glide/Priority;
.super Ljava/lang/Enum;
.source "Priority.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/bumptech/glide/Priority;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/bumptech/glide/Priority;

.field public final static enum HIGH:Lcom/bumptech/glide/Priority;

.field public final static enum IMMEDIATE:Lcom/bumptech/glide/Priority;

.field public final static enum LOW:Lcom/bumptech/glide/Priority;

.field public final static enum NORMAL:Lcom/bumptech/glide/Priority;

.method static constructor <clinit>()V
  .registers 6
  .line 9
    new-instance v0, Lcom/bumptech/glide/Priority;
    const-string v1, "IMMEDIATE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/bumptech/glide/Priority;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/bumptech/glide/Priority;->IMMEDIATE:Lcom/bumptech/glide/Priority;
  .line 10
    new-instance v1, Lcom/bumptech/glide/Priority;
    const-string v2, "HIGH"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/bumptech/glide/Priority;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/bumptech/glide/Priority;->HIGH:Lcom/bumptech/glide/Priority;
  .line 11
    new-instance v2, Lcom/bumptech/glide/Priority;
    const-string v3, "NORMAL"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/bumptech/glide/Priority;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/bumptech/glide/Priority;->NORMAL:Lcom/bumptech/glide/Priority;
  .line 12
    new-instance v3, Lcom/bumptech/glide/Priority;
    const-string v4, "LOW"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/bumptech/glide/Priority;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/bumptech/glide/Priority;->LOW:Lcom/bumptech/glide/Priority;
  .line 8
    filled-new-array { v0, v1, v2, v3 }, [Lcom/bumptech/glide/Priority;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/Priority;->$VALUES:[Lcom/bumptech/glide/Priority;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 8
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bumptech/glide/Priority;
  .registers 2
  .line 8
    const-class v0, Lcom/bumptech/glide/Priority;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/bumptech/glide/Priority;
    return-object p0
.end method

.method public static values()[Lcom/bumptech/glide/Priority;
  .registers 1
  .line 8
    sget-object v0, Lcom/bumptech/glide/Priority;->$VALUES:[Lcom/bumptech/glide/Priority;
    invoke-virtual { v0 }, [Lcom/bumptech/glide/Priority;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/bumptech/glide/Priority;
    return-object v0
.end method
