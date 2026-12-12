.class public final enum Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
.super Ljava/lang/Enum;
.source "ConcatAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ConcatAdapter$Config;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "StableIdMode"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;

.field public final static enum ISOLATED_STABLE_IDS:Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;

.field public final static enum NO_STABLE_IDS:Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;

.field public final static enum SHARED_STABLE_IDS:Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;

.method static constructor <clinit>()V
  .registers 5
  .line 402
    new-instance v0, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    const-string v1, "NO_STABLE_IDS"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;->NO_STABLE_IDS:Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
  .line 416
    new-instance v1, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    const-string v2, "ISOLATED_STABLE_IDS"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;->ISOLATED_STABLE_IDS:Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
  .line 427
    new-instance v2, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    const-string v3, "SHARED_STABLE_IDS"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;->SHARED_STABLE_IDS:Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
  .line 395
    filled-new-array { v0, v1, v2 }, [Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    move-result-object v0
    sput-object v0, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;->$VALUES:[Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 395
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
  .registers 2
  .line 395
    const-class v0, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    return-object p0
.end method

.method public static values()[Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
  .registers 1
  .line 395
    sget-object v0, Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;->$VALUES:[Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    invoke-virtual { v0 }, [Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;
    return-object v0
.end method
