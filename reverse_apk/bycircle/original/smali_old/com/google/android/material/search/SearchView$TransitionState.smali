.class public final enum Lcom/google/android/material/search/SearchView$TransitionState;
.super Ljava/lang/Enum;
.source "SearchView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/search/SearchView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "TransitionState"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/google/android/material/search/SearchView$TransitionState;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/google/android/material/search/SearchView$TransitionState;

.field public final static enum HIDDEN:Lcom/google/android/material/search/SearchView$TransitionState;

.field public final static enum HIDING:Lcom/google/android/material/search/SearchView$TransitionState;

.field public final static enum SHOWING:Lcom/google/android/material/search/SearchView$TransitionState;

.field public final static enum SHOWN:Lcom/google/android/material/search/SearchView$TransitionState;

.method private static synthetic $values()[Lcom/google/android/material/search/SearchView$TransitionState;
  .registers 4
  .line 1067
    sget-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->HIDING:Lcom/google/android/material/search/SearchView$TransitionState;
    sget-object v1, Lcom/google/android/material/search/SearchView$TransitionState;->HIDDEN:Lcom/google/android/material/search/SearchView$TransitionState;
    sget-object v2, Lcom/google/android/material/search/SearchView$TransitionState;->SHOWING:Lcom/google/android/material/search/SearchView$TransitionState;
    sget-object v3, Lcom/google/android/material/search/SearchView$TransitionState;->SHOWN:Lcom/google/android/material/search/SearchView$TransitionState;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/google/android/material/search/SearchView$TransitionState;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 1068
    new-instance v0, Lcom/google/android/material/search/SearchView$TransitionState;
    const-string v1, "HIDING"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/search/SearchView$TransitionState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->HIDING:Lcom/google/android/material/search/SearchView$TransitionState;
  .line 1069
    new-instance v0, Lcom/google/android/material/search/SearchView$TransitionState;
    const-string v1, "HIDDEN"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/search/SearchView$TransitionState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->HIDDEN:Lcom/google/android/material/search/SearchView$TransitionState;
  .line 1070
    new-instance v0, Lcom/google/android/material/search/SearchView$TransitionState;
    const-string v1, "SHOWING"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/search/SearchView$TransitionState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->SHOWING:Lcom/google/android/material/search/SearchView$TransitionState;
  .line 1071
    new-instance v0, Lcom/google/android/material/search/SearchView$TransitionState;
    const-string v1, "SHOWN"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/search/SearchView$TransitionState;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->SHOWN:Lcom/google/android/material/search/SearchView$TransitionState;
  .line 1067
    invoke-static { }, Lcom/google/android/material/search/SearchView$TransitionState;->$values()[Lcom/google/android/material/search/SearchView$TransitionState;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->$VALUES:[Lcom/google/android/material/search/SearchView$TransitionState;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 1067
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/google/android/material/search/SearchView$TransitionState;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1067
    const-class v0, Lcom/google/android/material/search/SearchView$TransitionState;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/google/android/material/search/SearchView$TransitionState;
    return-object p0
.end method

.method public static values()[Lcom/google/android/material/search/SearchView$TransitionState;
  .registers 1
  .line 1067
    sget-object v0, Lcom/google/android/material/search/SearchView$TransitionState;->$VALUES:[Lcom/google/android/material/search/SearchView$TransitionState;
    invoke-virtual { v0 }, [Lcom/google/android/material/search/SearchView$TransitionState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/android/material/search/SearchView$TransitionState;
    return-object v0
.end method
