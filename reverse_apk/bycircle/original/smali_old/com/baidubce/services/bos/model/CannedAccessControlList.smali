.class public final enum Lcom/baidubce/services/bos/model/CannedAccessControlList;
.super Ljava/lang/Enum;
.source "CannedAccessControlList.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidubce/services/bos/model/CannedAccessControlList;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/baidubce/services/bos/model/CannedAccessControlList;

.field public final static enum Private:Lcom/baidubce/services/bos/model/CannedAccessControlList;

.field public final static enum PublicRead:Lcom/baidubce/services/bos/model/CannedAccessControlList;

.field public final static enum PublicReadWrite:Lcom/baidubce/services/bos/model/CannedAccessControlList;

.field private final cannedAclHeader:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 6
  .line 27
    new-instance v0, Lcom/baidubce/services/bos/model/CannedAccessControlList;
    const/4 v1, 0
    const-string v2, "private"
    const-string v3, "Private"
    invoke-direct { v0, v3, v1, v2 }, Lcom/baidubce/services/bos/model/CannedAccessControlList;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v0, Lcom/baidubce/services/bos/model/CannedAccessControlList;->Private:Lcom/baidubce/services/bos/model/CannedAccessControlList;
  .line 32
    new-instance v1, Lcom/baidubce/services/bos/model/CannedAccessControlList;
    const/4 v2, 1
    const-string v3, "public-read"
    const-string v4, "PublicRead"
    invoke-direct { v1, v4, v2, v3 }, Lcom/baidubce/services/bos/model/CannedAccessControlList;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v1, Lcom/baidubce/services/bos/model/CannedAccessControlList;->PublicRead:Lcom/baidubce/services/bos/model/CannedAccessControlList;
  .line 37
    new-instance v2, Lcom/baidubce/services/bos/model/CannedAccessControlList;
    const/4 v3, 2
    const-string v4, "public-read-write"
    const-string v5, "PublicReadWrite"
    invoke-direct { v2, v5, v3, v4 }, Lcom/baidubce/services/bos/model/CannedAccessControlList;-><init>(Ljava/lang/String;ILjava/lang/String;)V
    sput-object v2, Lcom/baidubce/services/bos/model/CannedAccessControlList;->PublicReadWrite:Lcom/baidubce/services/bos/model/CannedAccessControlList;
  .line 23
    filled-new-array { v0, v1, v2 }, [Lcom/baidubce/services/bos/model/CannedAccessControlList;
    move-result-object v0
    sput-object v0, Lcom/baidubce/services/bos/model/CannedAccessControlList;->$VALUES:[Lcom/baidubce/services/bos/model/CannedAccessControlList;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 41
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 42
    iput-object p3, p0, Lcom/baidubce/services/bos/model/CannedAccessControlList;->cannedAclHeader:Ljava/lang/String;
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CannedAccessControlList;
  .registers 2
  .line 23
    const-class v0, Lcom/baidubce/services/bos/model/CannedAccessControlList;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidubce/services/bos/model/CannedAccessControlList;
    return-object p0
.end method

.method public static values()[Lcom/baidubce/services/bos/model/CannedAccessControlList;
  .registers 1
  .line 23
    sget-object v0, Lcom/baidubce/services/bos/model/CannedAccessControlList;->$VALUES:[Lcom/baidubce/services/bos/model/CannedAccessControlList;
    invoke-virtual { v0 }, [Lcom/baidubce/services/bos/model/CannedAccessControlList;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidubce/services/bos/model/CannedAccessControlList;
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CannedAccessControlList;->cannedAclHeader:Ljava/lang/String;
    return-object v0
.end method
