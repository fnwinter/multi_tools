.class public final synthetic Lcom/chad/library/adapter4/BaseQuickAdapter$WhenMappings;
.super Ljava/lang/Object;
.source "BaseQuickAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/BaseQuickAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4097
  name = "WhenMappings"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static synthetic $EnumSwitchMapping$0:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .registers 3
    invoke-static { }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->values()[Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->AlphaIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-virtual { v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v1, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ScaleIn:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-virtual { v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v1, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInBottom:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-virtual { v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v1, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInLeft:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-virtual { v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v1, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->SlideInRight:Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;
    invoke-virtual { v1 }, Lcom/chad/library/adapter4/BaseQuickAdapter$AnimationType;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sput-object v0, Lcom/chad/library/adapter4/BaseQuickAdapter$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
