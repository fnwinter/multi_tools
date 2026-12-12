.class synthetic Lcom/baidubce/util/JsonUtils$1;
.super Ljava/lang/Object;
.source "JsonUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/util/JsonUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$baidubce$services$bos$model$Permission:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .registers 3
  .line 183
    invoke-static { }, Lcom/baidubce/services/bos/model/Permission;->values()[Lcom/baidubce/services/bos/model/Permission;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/baidubce/util/JsonUtils$1;->$SwitchMap$com$baidubce$services$bos$model$Permission:[I
  :L0
    sget-object v1, Lcom/baidubce/services/bos/model/Permission;->FULL_CONTROL:Lcom/baidubce/services/bos/model/Permission;
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/Permission;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/baidubce/util/JsonUtils$1;->$SwitchMap$com$baidubce$services$bos$model$Permission:[I
    sget-object v1, Lcom/baidubce/services/bos/model/Permission;->READ:Lcom/baidubce/services/bos/model/Permission;
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/Permission;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/baidubce/util/JsonUtils$1;->$SwitchMap$com$baidubce$services$bos$model$Permission:[I
    sget-object v1, Lcom/baidubce/services/bos/model/Permission;->WRITE:Lcom/baidubce/services/bos/model/Permission;
    invoke-virtual { v1 }, Lcom/baidubce/services/bos/model/Permission;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    return-void
.end method
