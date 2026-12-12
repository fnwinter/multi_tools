.class synthetic Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;
.super Ljava/lang/Object;
.source "ScrollScaleAnimator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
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
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L8
  .registers 3
  .line 39
    invoke-static { }, Lcom/lxj/xpopup/enums/PopupAnimation;->values()[Lcom/lxj/xpopup/enums/PopupAnimation;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
  :L0
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 8
    aput v2, v0, v1
  :L8
    return-void
.end method
