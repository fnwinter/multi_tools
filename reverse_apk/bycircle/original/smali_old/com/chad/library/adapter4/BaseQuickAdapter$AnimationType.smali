.class public final enum Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
.super Ljava/lang/Enum;
.source "BaseQuickAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/BaseQuickAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "AnimationType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0007\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;",
    "",
    "(Ljava/lang/String;I)V",
    "AlphaIn",
    "ScaleIn",
    "SlideInBottom",
    "SlideInLeft",
    "SlideInRight",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field private final static synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private final static synthetic $VALUES:[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;

.field public final static enum AlphaIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;

.field public final static enum ScaleIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;

.field public final static enum SlideInBottom:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;

.field public final static enum SlideInLeft:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;

.field public final static enum SlideInRight:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;

.method private final static synthetic $values()[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
  .registers 5
    sget-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->AlphaIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    sget-object v1, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ScaleIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    sget-object v2, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInBottom:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    sget-object v3, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInLeft:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    sget-object v4, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInRight:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 791
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    const-string v1, "AlphaIn"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->AlphaIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    const-string v1, "ScaleIn"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ScaleIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    const-string v1, "SlideInBottom"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInBottom:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    const-string v1, "SlideInLeft"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInLeft:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    new-instance v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    const-string v1, "SlideInRight"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInRight:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-static { }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->$values()[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    move-result-object v0
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->$VALUES:[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    check-cast v0, [Ljava/lang/Enum;
    invoke-static { v0 }, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;
    move-result-object v0
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 790
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lkotlin/enums/EnumEntries<",
      "Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;",
      ">;"
    }
  .end annotation
  .registers 1
    sget-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->$ENTRIES:Lkotlin/enums/EnumEntries;
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
  .registers 2
    const-class v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    return-object p0
.end method

.method public static values()[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
  .registers 1
    sget-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->$VALUES:[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-virtual { v0 }, [Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    return-object v0
.end method
