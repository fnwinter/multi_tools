.class public final Lcom/blankj/utilcode/constant/PermissionConstants;
.super Ljava/lang/Object;
.source "PermissionConstants.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/constant/PermissionConstants$PermissionGroup;
  }
.end annotation

.field public final static ACTIVITY_RECOGNITION:Ljava/lang/String; = "ACTIVITY_RECOGNITION"

.field public final static CALENDAR:Ljava/lang/String; = "CALENDAR"

.field public final static CAMERA:Ljava/lang/String; = "CAMERA"

.field public final static CONTACTS:Ljava/lang/String; = "CONTACTS"

.field private final static GROUP_ACTIVITY_RECOGNITION:[Ljava/lang/String;

.field private final static GROUP_CALENDAR:[Ljava/lang/String;

.field private final static GROUP_CAMERA:[Ljava/lang/String;

.field private final static GROUP_CONTACTS:[Ljava/lang/String;

.field private final static GROUP_LOCATION:[Ljava/lang/String;

.field private final static GROUP_MICROPHONE:[Ljava/lang/String;

.field private final static GROUP_PHONE:[Ljava/lang/String;

.field private final static GROUP_PHONE_BELOW_O:[Ljava/lang/String;

.field private final static GROUP_SENSORS:[Ljava/lang/String;

.field private final static GROUP_SMS:[Ljava/lang/String;

.field private final static GROUP_STORAGE:[Ljava/lang/String;

.field public final static LOCATION:Ljava/lang/String; = "LOCATION"

.field public final static MICROPHONE:Ljava/lang/String; = "MICROPHONE"

.field public final static PHONE:Ljava/lang/String; = "PHONE"

.field public final static SENSORS:Ljava/lang/String; = "SENSORS"

.field public final static SMS:Ljava/lang/String; = "SMS"

.field public final static STORAGE:Ljava/lang/String; = "STORAGE"

.method static constructor <clinit>()V
  .registers 19
    const/4 v0, 2
  .line 34
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "android.permission.READ_CALENDAR"
    const/4 v3, 0
    aput-object v2, v1, v3
    const-string v2, "android.permission.WRITE_CALENDAR"
    const/4 v4, 1
    aput-object v2, v1, v4
    sput-object v1, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_CALENDAR:[Ljava/lang/String;
  .line 37
    new-array v1, v4, [Ljava/lang/String;
    const-string v2, "android.permission.CAMERA"
    aput-object v2, v1, v3
    sput-object v1, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_CAMERA:[Ljava/lang/String;
    const/4 v1, 3
  .line 40
    new-array v2, v1, [Ljava/lang/String;
    const-string v5, "android.permission.READ_CONTACTS"
    aput-object v5, v2, v3
    const-string v5, "android.permission.WRITE_CONTACTS"
    aput-object v5, v2, v4
    const-string v5, "android.permission.GET_ACCOUNTS"
    aput-object v5, v2, v0
    sput-object v2, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_CONTACTS:[Ljava/lang/String;
  .line 43
    new-array v2, v1, [Ljava/lang/String;
    const-string v5, "android.permission.ACCESS_FINE_LOCATION"
    aput-object v5, v2, v3
    const-string v5, "android.permission.ACCESS_COARSE_LOCATION"
    aput-object v5, v2, v4
    const-string v5, "android.permission.ACCESS_BACKGROUND_LOCATION"
    aput-object v5, v2, v0
    sput-object v2, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_LOCATION:[Ljava/lang/String;
  .line 46
    new-array v2, v4, [Ljava/lang/String;
    const-string v5, "android.permission.RECORD_AUDIO"
    aput-object v5, v2, v3
    sput-object v2, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_MICROPHONE:[Ljava/lang/String;
    const/16 v2, 9
  .line 49
    new-array v2, v2, [Ljava/lang/String;
    const-string v5, "android.permission.READ_PHONE_STATE"
    aput-object v5, v2, v3
    const-string v6, "android.permission.READ_PHONE_NUMBERS"
    aput-object v6, v2, v4
    const-string v7, "android.permission.CALL_PHONE"
    aput-object v7, v2, v0
    const-string v8, "android.permission.READ_CALL_LOG"
    aput-object v8, v2, v1
    const/4 v9, 4
    const-string v10, "android.permission.WRITE_CALL_LOG"
    aput-object v10, v2, v9
    const/4 v11, 5
    const-string v12, "com.android.voicemail.permission.ADD_VOICEMAIL"
    aput-object v12, v2, v11
    const/4 v13, 6
    const-string v14, "android.permission.USE_SIP"
    aput-object v14, v2, v13
    const/4 v15, 7
    const-string v16, "android.permission.PROCESS_OUTGOING_CALLS"
    aput-object v16, v2, v15
    const-string v17, "android.permission.ANSWER_PHONE_CALLS"
    move/from16 v18, v1
    const/16 v1, 8
    aput-object v17, v2, v1
    sput-object v2, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_PHONE:[Ljava/lang/String;
  .line 54
    new-array v1, v1, [Ljava/lang/String;
    aput-object v5, v1, v3
    aput-object v6, v1, v4
    aput-object v7, v1, v0
    aput-object v8, v1, v18
    aput-object v10, v1, v9
    aput-object v12, v1, v11
    aput-object v14, v1, v13
    aput-object v16, v1, v15
    sput-object v1, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_PHONE_BELOW_O:[Ljava/lang/String;
  .line 59
    new-array v1, v4, [Ljava/lang/String;
    const-string v2, "android.permission.BODY_SENSORS"
    aput-object v2, v1, v3
    sput-object v1, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_SENSORS:[Ljava/lang/String;
  .line 62
    new-array v1, v11, [Ljava/lang/String;
    const-string v2, "android.permission.SEND_SMS"
    aput-object v2, v1, v3
    const-string v2, "android.permission.RECEIVE_SMS"
    aput-object v2, v1, v4
    const-string v2, "android.permission.READ_SMS"
    aput-object v2, v1, v0
    const-string v2, "android.permission.RECEIVE_WAP_PUSH"
    aput-object v2, v1, v18
    const-string v2, "android.permission.RECEIVE_MMS"
    aput-object v2, v1, v9
    sput-object v1, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_SMS:[Ljava/lang/String;
  .line 66
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"
    aput-object v1, v0, v3
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object v1, v0, v4
    sput-object v0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;
  .line 69
    new-array v0, v4, [Ljava/lang/String;
    const-string v1, "android.permission.ACTIVITY_RECOGNITION"
    aput-object v1, v0, v3
    sput-object v0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_ACTIVITY_RECOGNITION:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getPermissions(Ljava/lang/String;)[Ljava/lang/String;
  .registers 5
    const/4 v0, 0
    if-nez p0, :L0
  .line 79
    new-array p0, v0, [Ljava/lang/String;
    return-object p0
  :L0
  .line 80
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/4 v2, 1
    const/4 v3, -1
    sparse-switch v1, :L32
    goto/16 :L21
  :L1
    const-string v1, "CAMERA"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    goto/16 :L21
  :L2
    const/16 v3, 9
    goto/16 :L21
  :L3
    const-string v1, "MICROPHONE"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    goto/16 :L21
  :L4
    const/16 v3, 8
    goto/16 :L21
  :L5
    const-string v1, "CALENDAR"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L6
    goto :L21
  :L6
    const/4 v3, 7
    goto :L21
  :L7
    const-string v1, "CONTACTS"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L8
    goto :L21
  :L8
    const/4 v3, 6
    goto :L21
  :L9
    const-string v1, "ACTIVITY_RECOGNITION"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L10
    goto :L21
  :L10
    const/4 v3, 5
    goto :L21
  :L11
    const-string v1, "PHONE"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L12
    goto :L21
  :L12
    const/4 v3, 4
    goto :L21
  :L13
    const-string v1, "SMS"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L14
    goto :L21
  :L14
    const/4 v3, 3
    goto :L21
  :L15
    const-string v1, "STORAGE"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L16
    goto :L21
  :L16
    const/4 v3, 2
    goto :L21
  :L17
    const-string v1, "SENSORS"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L18
    goto :L21
  :L18
    move v3, v2
    goto :L21
  :L19
    const-string v1, "LOCATION"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L20
    goto :L21
  :L20
    move v3, v0
  :L21
    packed-switch v3, :L33
  .line 106
    new-array v1, v2, [Ljava/lang/String;
    aput-object p0, v1, v0
    return-object v1
  :L22
  .line 84
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_CAMERA:[Ljava/lang/String;
    return-object p0
  :L23
  .line 90
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_MICROPHONE:[Ljava/lang/String;
    return-object p0
  :L24
  .line 82
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_CALENDAR:[Ljava/lang/String;
    return-object p0
  :L25
  .line 86
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_CONTACTS:[Ljava/lang/String;
    return-object p0
  :L26
  .line 104
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_ACTIVITY_RECOGNITION:[Ljava/lang/String;
    return-object p0
  :L27
  .line 95
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_PHONE:[Ljava/lang/String;
    return-object p0
  :L28
  .line 100
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_SMS:[Ljava/lang/String;
    return-object p0
  :L29
  .line 102
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;
    return-object p0
  :L30
  .line 98
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_SENSORS:[Ljava/lang/String;
    return-object p0
  :L31
  .line 88
    sget-object p0, Lcom/blankj/utilcode/constant/PermissionConstants;->GROUP_LOCATION:[Ljava/lang/String;
    return-object p0
  :L32
  .sparse-switch
    -1611296843 -> :L19
    -1596608551 -> :L17
    -1166291365 -> :L15
    82233 -> :L13
    76105038 -> :L11
    140654183 -> :L9
    215175251 -> :L7
    604302142 -> :L5
    1856013610 -> :L3
    1980544805 -> :L1
  .end sparse-switch
  :L33
  .packed-switch 0
    :L31
    :L30
    :L29
    :L28
    :L27
    :L26
    :L25
    :L24
    :L23
    :L22
  .end packed-switch
.end method
