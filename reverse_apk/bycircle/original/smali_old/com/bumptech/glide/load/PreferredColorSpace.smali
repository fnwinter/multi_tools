.class public final enum Lcom/bumptech/glide/load/PreferredColorSpace;
.super Ljava/lang/Enum;
.source "PreferredColorSpace.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/bumptech/glide/load/PreferredColorSpace;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/bumptech/glide/load/PreferredColorSpace;

.field public final static enum DISPLAY_P3:Lcom/bumptech/glide/load/PreferredColorSpace;

.field public final static enum SRGB:Lcom/bumptech/glide/load/PreferredColorSpace;

.method static constructor <clinit>()V
  .registers 4
  .line 33
    new-instance v0, Lcom/bumptech/glide/load/PreferredColorSpace;
    const-string v1, "SRGB"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/bumptech/glide/load/PreferredColorSpace;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/bumptech/glide/load/PreferredColorSpace;->SRGB:Lcom/bumptech/glide/load/PreferredColorSpace;
  .line 35
    new-instance v1, Lcom/bumptech/glide/load/PreferredColorSpace;
    const-string v2, "DISPLAY_P3"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/bumptech/glide/load/PreferredColorSpace;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/bumptech/glide/load/PreferredColorSpace;->DISPLAY_P3:Lcom/bumptech/glide/load/PreferredColorSpace;
  .line 31
    filled-new-array { v0, v1 }, [Lcom/bumptech/glide/load/PreferredColorSpace;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/PreferredColorSpace;->$VALUES:[Lcom/bumptech/glide/load/PreferredColorSpace;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 31
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bumptech/glide/load/PreferredColorSpace;
  .registers 2
  .line 31
    const-class v0, Lcom/bumptech/glide/load/PreferredColorSpace;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/bumptech/glide/load/PreferredColorSpace;
    return-object p0
.end method

.method public static values()[Lcom/bumptech/glide/load/PreferredColorSpace;
  .registers 1
  .line 31
    sget-object v0, Lcom/bumptech/glide/load/PreferredColorSpace;->$VALUES:[Lcom/bumptech/glide/load/PreferredColorSpace;
    invoke-virtual { v0 }, [Lcom/bumptech/glide/load/PreferredColorSpace;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/bumptech/glide/load/PreferredColorSpace;
    return-object v0
.end method
