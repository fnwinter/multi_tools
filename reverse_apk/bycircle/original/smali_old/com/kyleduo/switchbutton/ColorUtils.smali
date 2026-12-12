.class public Lcom/kyleduo/switchbutton/ColorUtils;
.super Ljava/lang/Object;
.source "ColorUtils.java"

.field private final static CHECKED_ATTR:I = 16842912

.field private final static ENABLE_ATTR:I = 16842910

.field private final static PRESSED_ATTR:I = 16842919

.method public constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static generateBackColorWithTintColor(I)Landroid/content/res/ColorStateList;
  .registers 9
    const v0, -16842910
    const v1, 16842912
  .line 36
    filled-new-array { v0, v1 }, [I
    move-result-object v2
    filled-new-array { v0 }, [I
    move-result-object v3
    const v0, 16842919
    filled-new-array { v1, v0 }, [I
    move-result-object v4
    const v5, -16842912
    filled-new-array { v5, v0 }, [I
    move-result-object v0
    filled-new-array { v1 }, [I
    move-result-object v6
    filled-new-array { v5 }, [I
    move-result-object v7
    move-object v5, v0
    filled-new-array/range { v2 .. v7 }, [[I
    move-result-object v0
    const/high16 v1, -7936
    sub-int v2, p0, v1
    const/high16 v1, -12288
    sub-int v6, p0, v1
    const/high16 v5, 8192
    const/high16 v7, 8192
    const/high16 v3, 4096
    move v4, v6
  .line 45
    filled-new-array/range { v2 .. v7 }, [I
    move-result-object p0
  .line 53
    new-instance v1, Landroid/content/res/ColorStateList;
    invoke-direct { v1, v0, p0 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object v1
.end method

.method static generateThumbColorWithTintColor(I)Landroid/content/res/ColorStateList;
  .registers 9
    const v0, -16842910
    const v1, 16842912
  .line 15
    filled-new-array { v0, v1 }, [I
    move-result-object v2
    filled-new-array { v0 }, [I
    move-result-object v3
    const v0, 16842919
    const v4, -16842912
    filled-new-array { v0, v4 }, [I
    move-result-object v5
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    filled-new-array { v1 }, [I
    move-result-object v6
    filled-new-array { v4 }, [I
    move-result-object v7
    move-object v4, v5
    move-object v5, v0
    filled-new-array/range { v2 .. v7 }, [[I
    move-result-object v0
    const/high16 v1, -22016
    sub-int v2, p0, v1
    const/high16 v1, -26368
    sub-int v5, p0, v1
    const/high16 v1, -256
    or-int v6, p0, v1
    const v7, -1118482
    const v3, -4539718
    move v4, v5
  .line 24
    filled-new-array/range { v2 .. v7 }, [I
    move-result-object p0
  .line 32
    new-instance v1, Landroid/content/res/ColorStateList;
    invoke-direct { v1, v0, p0 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object v1
.end method
