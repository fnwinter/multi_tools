.class public Lcom/luck/picture/lib/config/SelectMimeType;
.super Ljava/lang/Object;
.source "SelectMimeType.java"

.field public final static SYSTEM_ALL:Ljava/lang/String; = "image/*,video/*"

.field public final static SYSTEM_AUDIO:Ljava/lang/String; = "audio/*"

.field public final static SYSTEM_IMAGE:Ljava/lang/String; = "image/*"

.field public final static SYSTEM_VIDEO:Ljava/lang/String; = "video/*"

.field public final static TYPE_ALL:I = 0

.field public final static TYPE_AUDIO:I = 3

.field public final static TYPE_IMAGE:I = 1

.field public final static TYPE_VIDEO:I = 2

.method public constructor <init>()V
  .registers 1
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static ofAll()I
  .registers 1
    const/4 v0, 0
    return v0
.end method

.method public static ofAudio()I
  .registers 1
    const/4 v0, 3
    return v0
.end method

.method public static ofImage()I
  .registers 1
    const/4 v0, 1
    return v0
.end method

.method public static ofVideo()I
  .registers 1
    const/4 v0, 2
    return v0
.end method
