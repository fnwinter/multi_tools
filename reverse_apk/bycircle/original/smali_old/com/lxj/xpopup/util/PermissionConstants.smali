.class public final Lcom/lxj/xpopup/util/PermissionConstants;
.super Ljava/lang/Object;
.source "PermissionConstants.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/lxj/xpopup/util/PermissionConstants$PermissionGroup;
  }
.end annotation

.field private final static GROUP_STORAGE:[Ljava/lang/String;

.field public final static STORAGE:Ljava/lang/String; = "STORAGE"

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 2
  .line 23
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.READ_EXTERNAL_STORAGE"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object v2, v0, v1
    sput-object v0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getPermissions(Ljava/lang/String;)[Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "permission"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    if-nez p0, :L0
  .line 33
    new-array p0, v0, [Ljava/lang/String;
    return-object p0
  :L0
  .line 34
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    const-string v1, "STORAGE"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    const/4 v1, 1
  .line 38
    new-array v1, v1, [Ljava/lang/String;
    aput-object p0, v1, v0
    return-object v1
  :L1
  .line 36
    sget-object p0, Lcom/lxj/xpopup/util/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;
    return-object p0
.end method
