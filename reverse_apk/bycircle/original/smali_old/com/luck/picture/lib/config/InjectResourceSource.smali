.class public final Lcom/luck/picture/lib/config/InjectResourceSource;
.super Ljava/lang/Object;
.source "InjectResourceSource.java"

.field public final static ALBUM_ITEM_LAYOUT_RESOURCE:I = 6

.field public final static DEFAULT_LAYOUT_RESOURCE:I = 0

.field public final static MAIN_ITEM_AUDIO_LAYOUT_RESOURCE:I = 5

.field public final static MAIN_ITEM_IMAGE_LAYOUT_RESOURCE:I = 3

.field public final static MAIN_ITEM_VIDEO_LAYOUT_RESOURCE:I = 4

.field public final static MAIN_SELECTOR_LAYOUT_RESOURCE:I = 1

.field public final static PREVIEW_GALLERY_ITEM_LAYOUT_RESOURCE:I = 9

.field public final static PREVIEW_ITEM_AUDIO_LAYOUT_RESOURCE:I = 10

.field public final static PREVIEW_ITEM_IMAGE_LAYOUT_RESOURCE:I = 7

.field public final static PREVIEW_ITEM_VIDEO_LAYOUT_RESOURCE:I = 8

.field public final static PREVIEW_LAYOUT_RESOURCE:I = 2

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
  .registers 4
    if-eqz p2, :L0
  .line 88
    iget-object v0, p2, Lcom/luck/picture/lib/config/SelectorConfig;->onLayoutResourceListener:Lcom/luck/picture/lib/interfaces/OnInjectLayoutResourceListener;
    if-eqz v0, :L0
  .line 89
    iget-object p2, p2, Lcom/luck/picture/lib/config/SelectorConfig;->onLayoutResourceListener:Lcom/luck/picture/lib/interfaces/OnInjectLayoutResourceListener;
    invoke-interface { p2, p0, p1 }, Lcom/luck/picture/lib/interfaces/OnInjectLayoutResourceListener;->getLayoutResourceId(Landroid/content/Context;I)I
    move-result p0
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method
