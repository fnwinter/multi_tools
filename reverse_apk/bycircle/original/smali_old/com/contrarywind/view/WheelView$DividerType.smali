.class public final enum Lcom/contrarywind/view/WheelView$DividerType;
.super Ljava/lang/Enum;
.source "WheelView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/contrarywind/view/WheelView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "DividerType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/contrarywind/view/WheelView$DividerType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/contrarywind/view/WheelView$DividerType;

.field public final static enum CIRCLE:Lcom/contrarywind/view/WheelView$DividerType;

.field public final static enum FILL:Lcom/contrarywind/view/WheelView$DividerType;

.field public final static enum WRAP:Lcom/contrarywind/view/WheelView$DividerType;

.method static constructor <clinit>()V
  .registers 5
  .line 42
    new-instance v0, Lcom/contrarywind/view/WheelView$DividerType;
    const-string v1, "FILL"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/contrarywind/view/WheelView$DividerType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/contrarywind/view/WheelView$DividerType;->FILL:Lcom/contrarywind/view/WheelView$DividerType;
    new-instance v1, Lcom/contrarywind/view/WheelView$DividerType;
    const-string v2, "WRAP"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/contrarywind/view/WheelView$DividerType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/contrarywind/view/WheelView$DividerType;->WRAP:Lcom/contrarywind/view/WheelView$DividerType;
    new-instance v2, Lcom/contrarywind/view/WheelView$DividerType;
    const-string v3, "CIRCLE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/contrarywind/view/WheelView$DividerType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/contrarywind/view/WheelView$DividerType;->CIRCLE:Lcom/contrarywind/view/WheelView$DividerType;
  .line 41
    filled-new-array { v0, v1, v2 }, [Lcom/contrarywind/view/WheelView$DividerType;
    move-result-object v0
    sput-object v0, Lcom/contrarywind/view/WheelView$DividerType;->$VALUES:[Lcom/contrarywind/view/WheelView$DividerType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 41
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/contrarywind/view/WheelView$DividerType;
  .registers 2
  .line 41
    const-class v0, Lcom/contrarywind/view/WheelView$DividerType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/contrarywind/view/WheelView$DividerType;
    return-object p0
.end method

.method public static values()[Lcom/contrarywind/view/WheelView$DividerType;
  .registers 1
  .line 41
    sget-object v0, Lcom/contrarywind/view/WheelView$DividerType;->$VALUES:[Lcom/contrarywind/view/WheelView$DividerType;
    invoke-virtual { v0 }, [Lcom/contrarywind/view/WheelView$DividerType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/contrarywind/view/WheelView$DividerType;
    return-object v0
.end method
