.class synthetic Lcom/scwang/smart/refresh/header/ClassicsHeader$1;
.super Ljava/lang/Object;
.source "ClassicsHeader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/scwang/smart/refresh/header/ClassicsHeader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .registers 3
  .line 260
    invoke-static { }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->values()[Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
  :L0
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToTwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v0, Lcom/scwang/smart/refresh/header/ClassicsHeader$1;->$SwitchMap$com$scwang$smart$refresh$layout$constant$RefreshState:[I
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    return-void
.end method
