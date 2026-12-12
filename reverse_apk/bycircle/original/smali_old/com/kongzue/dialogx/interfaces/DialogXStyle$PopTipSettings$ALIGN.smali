.class public final enum Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
.super Ljava/lang/Enum;
.source "DialogXStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "ALIGN"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.field public final static enum BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.field public final static enum BOTTOM_INSIDE:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.field public final static enum CENTER:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.field public final static enum TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.field public final static enum TOP_INSIDE:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;

.method static constructor <clinit>()V
  .registers 7
  .line 434
    new-instance v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    const-string v1, "CENTER"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->CENTER:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .line 435
    new-instance v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    const-string v2, "TOP"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .line 436
    new-instance v2, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    const-string v3, "BOTTOM"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .line 437
    new-instance v3, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    const-string v4, "TOP_INSIDE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->TOP_INSIDE:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .line 438
    new-instance v4, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    const-string v5, "BOTTOM_INSIDE"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->BOTTOM_INSIDE:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .line 433
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    move-result-object v0
    sput-object v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->$VALUES:[Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 433
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .registers 2
  .line 433
    const-class v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    return-object p0
.end method

.method public static values()[Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
  .registers 1
  .line 433
    sget-object v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->$VALUES:[Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    invoke-virtual { v0 }, [Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings$ALIGN;
    return-object v0
.end method
