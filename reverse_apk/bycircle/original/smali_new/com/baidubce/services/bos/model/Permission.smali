.class public final enum Lcom/baidubce/services/bos/model/Permission;
.super Ljava/lang/Enum;
.source "Permission.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/services/bos/model/Permission;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/services/bos/model/Permission;

.field public final static enum FULL_CONTROL:Lcom/baidubce/services/bos/model/Permission;

.field public final static enum READ:Lcom/baidubce/services/bos/model/Permission;

.field public final static enum WRITE:Lcom/baidubce/services/bos/model/Permission;

.method static constructor <clinit>()V
  .registers 5
  .line 20
    new-instance v0, Lcom/baidubce/services/bos/model/Permission;
    const-string v1, "FULL_CONTROL"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidubce/services/bos/model/Permission;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidubce/services/bos/model/Permission;->FULL_CONTROL:Lcom/baidubce/services/bos/model/Permission;
    new-instance v1, Lcom/baidubce/services/bos/model/Permission;
    const-string v2, "READ"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidubce/services/bos/model/Permission;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidubce/services/bos/model/Permission;->READ:Lcom/baidubce/services/bos/model/Permission;
    new-instance v2, Lcom/baidubce/services/bos/model/Permission;
    const-string v3, "WRITE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidubce/services/bos/model/Permission;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidubce/services/bos/model/Permission;->WRITE:Lcom/baidubce/services/bos/model/Permission;
  .line 19
    filled-new-array { v0, v1, v2 }, [Lcom/baidubce/services/bos/model/Permission;
    move-result-object v0
    sput-object v0, Lcom/baidubce/services/bos/model/Permission;->$VALUES:[Lcom/baidubce/services/bos/model/Permission;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 19
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/services/bos/model/Permission;
  .registers 2
  .line 19
    const-class v0, Lcom/baidubce/services/bos/model/Permission;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/services/bos/model/Permission;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/services/bos/model/Permission;
  .registers 1
  .line 19
    sget-object v0, Lcom/baidubce/services/bos/model/Permission;->$VALUES:[Lcom/baidubce/services/bos/model/Permission;
    invoke-virtual { v0 }, [Lcom/baidubce/services/bos/model/Permission;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/services/bos/model/Permission;
    return-object v0
.end method
