.class public Lcom/luck/picture/lib/config/PermissionEvent;
.super Ljava/lang/Object;
.source "PermissionEvent.java"

.field public final static EVENT_IMAGE_CAMERA:I = 0

.field public final static EVENT_SOURCE_DATA:I = -1

.field public final static EVENT_SYSTEM_SOURCE_DATA:I = -2

.field public final static EVENT_VIDEO_CAMERA:I

.method static constructor <clinit>()V
  .registers 1
  .line 11
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofImage()I
    move-result v0
    sput v0, Lcom/luck/picture/lib/config/PermissionEvent;->EVENT_IMAGE_CAMERA:I
  .line 12
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofVideo()I
    move-result v0
    sput v0, Lcom/luck/picture/lib/config/PermissionEvent;->EVENT_VIDEO_CAMERA:I
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
