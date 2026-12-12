.class synthetic Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;
.super Ljava/lang/Object;
.source "ScaleAlphaAnimator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .registers 3
  .line 37
    invoke-static { }, Lcom/lxj/xpopup/enums/PopupAnimation;->values()[Lcom/lxj/xpopup/enums/PopupAnimation;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
  :L0
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    return-void
.end method
