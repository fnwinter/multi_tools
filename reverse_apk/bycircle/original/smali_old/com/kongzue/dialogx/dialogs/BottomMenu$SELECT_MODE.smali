.class public final enum Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
.super Ljava/lang/Enum;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "SELECT_MODE"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;

.field public final static enum MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;

.field public final static enum NONE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;

.field public final static enum SINGLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;

.method static constructor <clinit>()V
  .registers 5
  .line 50
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const-string v1, "NONE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->NONE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .line 51
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const-string v2, "SINGLE"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->SINGLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .line 52
    new-instance v2, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    const-string v3, "MULTIPLE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .line 49
    filled-new-array { v0, v1, v2 }, [Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    move-result-object v0
    sput-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->$VALUES:[Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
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
  .line 49
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 49
    const-class v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    return-object p0
.end method

.method public static values()[Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
  .registers 1
  .line 49
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->$VALUES:[Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    invoke-virtual { v0 }, [Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    return-object v0
.end method
