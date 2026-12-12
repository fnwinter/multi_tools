.class synthetic Lcom/lxj/xpopup/core/BasePopupView$10;
.super Ljava/lang/Object;
.source "BasePopupView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/core/BasePopupView;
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
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L10 .. :L11 } :L11
  .catch Ljava/lang/NoSuchFieldError; { :L11 .. :L12 } :L12
  .catch Ljava/lang/NoSuchFieldError; { :L12 .. :L13 } :L13
  .catch Ljava/lang/NoSuchFieldError; { :L13 .. :L14 } :L14
  .catch Ljava/lang/NoSuchFieldError; { :L14 .. :L15 } :L15
  .catch Ljava/lang/NoSuchFieldError; { :L15 .. :L16 } :L16
  .catch Ljava/lang/NoSuchFieldError; { :L16 .. :L17 } :L17
  .catch Ljava/lang/NoSuchFieldError; { :L17 .. :L18 } :L18
  .catch Ljava/lang/NoSuchFieldError; { :L18 .. :L19 } :L19
  .catch Ljava/lang/NoSuchFieldError; { :L19 .. :L20 } :L20
  .catch Ljava/lang/NoSuchFieldError; { :L20 .. :L21 } :L21
  .catch Ljava/lang/NoSuchFieldError; { :L21 .. :L22 } :L22
  .registers 3
  .line 479
    invoke-static { }, Lcom/lxj/xpopup/enums/PopupAnimation;->values()[Lcom/lxj/xpopup/enums/PopupAnimation;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
  :L0
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromCenter:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScaleAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 8
    aput v2, v0, v1
  :L8
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateAlphaFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 9
    aput v2, v0, v1
  :L9
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 10
    aput v2, v0, v1
  :L10
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 11
    aput v2, v0, v1
  :L11
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 12
    aput v2, v0, v1
  :L12
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->TranslateFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 13
    aput v2, v0, v1
  :L13
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeft:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 14
    aput v2, v0, v1
  :L14
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 15
    aput v2, v0, v1
  :L15
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 16
    aput v2, v0, v1
  :L16
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightTop:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 17
    aput v2, v0, v1
  :L17
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRight:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 18
    aput v2, v0, v1
  :L18
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromRightBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 19
    aput v2, v0, v1
  :L19
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 20
    aput v2, v0, v1
  :L20
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->ScrollAlphaFromLeftBottom:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 21
    aput v2, v0, v1
  :L21
    sget-object v0, Lcom/lxj/xpopup/core/BasePopupView$10;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    sget-object v1, Lcom/lxj/xpopup/enums/PopupAnimation;->NoAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    const/16 v2, 22
    aput v2, v0, v1
  :L22
    return-void
.end method
