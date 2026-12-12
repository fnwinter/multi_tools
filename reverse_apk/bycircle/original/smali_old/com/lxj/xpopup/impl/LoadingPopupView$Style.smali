.class public final enum Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
.super Ljava/lang/Enum;
.source "LoadingPopupView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/impl/LoadingPopupView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "Style"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/lxj/xpopup/impl/LoadingPopupView$Style;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/lxj/xpopup/impl/LoadingPopupView$Style;

.field public final static enum ProgressBar:Lcom/lxj/xpopup/impl/LoadingPopupView$Style;

.field public final static enum Spinner:Lcom/lxj/xpopup/impl/LoadingPopupView$Style;

.method static constructor <clinit>()V
  .registers 4
  .line 28
    new-instance v0, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    const-string v1, "Spinner"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;->Spinner:Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    new-instance v1, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    const-string v2, "ProgressBar"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;->ProgressBar:Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
  .line 27
    filled-new-array { v0, v1 }, [Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    move-result-object v0
    sput-object v0, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;->$VALUES:[Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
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
  .line 27
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 27
    const-class v0, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
  .registers 1
  .line 27
    sget-object v0, Lcom/lxj/xpopup/impl/LoadingPopupView$Style;->$VALUES:[Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    invoke-virtual { v0 }, [Lcom/lxj/xpopup/impl/LoadingPopupView$Style;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/lxj/xpopup/impl/LoadingPopupView$Style;
    return-object v0
.end method
