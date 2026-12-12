.class public Lcom/aigestudio/wheelpicker/WheelPicker;
.super Landroid/view/View;
.implements Lcom/aigestudio/wheelpicker/IDebug;
.implements Lcom/aigestudio/wheelpicker/IWheelPicker;
.source "WheelPicker.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/aigestudio/wheelpicker/WheelPicker$Companion;,
    Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;,
    Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nWheelPicker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WheelPicker.kt\ncom/aigestudio/wheelpicker/WheelPicker\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1073:1\n1855#2,2:1074\n*S KotlinDebug\n*F\n+ 1 WheelPicker.kt\ncom/aigestudio/wheelpicker/WheelPicker\n*L\n507#1:1074,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u00a6\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008%\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0008\t\u0008\u0017\u0018\u0000 \u00aa\u00012\u00020\u00012\u00020\u00022\u00020\u0003:\u0006\u00aa\u0001\u00ab\u0001\u00ac\u0001B\u001b\u0008\u0007\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010}\u001a\u00020~H\u0002J\u0011\u0010\u001a\u00020\u000e2\u0007\u0010\u0080\u0001\u001a\u00020\u000eH\u0002J\u0012\u0010\u0081\u0001\u001a\u00020\u000e2\u0007\u0010\u0082\u0001\u001a\u00020\u000eH\u0002J\t\u0010\u0083\u0001\u001a\u00020~H\u0002J\t\u0010\u0084\u0001\u001a\u00020~H\u0002J\t\u0010\u0085\u0001\u001a\u00020~H\u0002J\t\u0010\u0086\u0001\u001a\u00020~H\u0016J\u0012\u0010\u0087\u0001\u001a\u00020\u000e2\u0007\u0010\u0080\u0001\u001a\u00020\u000eH\u0002J\t\u0010\u0088\u0001\u001a\u00020~H\u0002J\u0008\u0010#\u001a\u00020$H\u0016J\u0012\u0010\u0089\u0001\u001a\u00020$2\u0007\u0010\u008a\u0001\u001a\u00020\u000eH\u0002J$\u0010\u008b\u0001\u001a\u00020\u000e2\u0007\u0010\u008c\u0001\u001a\u00020\u000e2\u0007\u0010\u008d\u0001\u001a\u00020\u000e2\u0007\u0010\u008e\u0001\u001a\u00020\u000eH\u0002J\u0013\u0010\u008f\u0001\u001a\u00020~2\u0008\u0010\u0090\u0001\u001a\u00030\u0091\u0001H\u0014J\u001b\u0010\u0092\u0001\u001a\u00020~2\u0007\u0010\u0093\u0001\u001a\u00020\u000e2\u0007\u0010\u0094\u0001\u001a\u00020\u000eH\u0014J-\u0010\u0095\u0001\u001a\u00020~2\u0007\u0010\u0096\u0001\u001a\u00020\u000e2\u0007\u0010\u0097\u0001\u001a\u00020\u000e2\u0007\u0010\u0098\u0001\u001a\u00020\u000e2\u0007\u0010\u0099\u0001\u001a\u00020\u000eH\u0014J\u0013\u0010\u009a\u0001\u001a\u00020$2\u0008\u0010\u009b\u0001\u001a\u00030\u009c\u0001H\u0016J\u0011\u0010\u009d\u0001\u001a\u00020~2\u0006\u00106\u001a\u00020$H\u0016Ja\u0010\u009e\u0001\u001a\u00020~2X\u0010\u009f\u0001\u001aS\u0012\u0016\u0012\u00140\u0000\u00a2\u0006\u000f\u0008\u00a1\u0001\u0012\n\u0008\u00a2\u0001\u0012\u0005\u0008\u0008(\u00a3\u0001\u0012\u0018\u0012\u0016\u0018\u00010\u00a4\u0001\u00a2\u0006\u000e\u0008\u00a1\u0001\u0012\t\u0008\u00a2\u0001\u0012\u0004\u0008\u0008(\u0017\u0012\u0016\u0012\u00140\u000e\u00a2\u0006\u000f\u0008\u00a1\u0001\u0012\n\u0008\u00a2\u0001\u0012\u0005\u0008\u0008(\u008a\u0001\u0012\u0004\u0012\u00020~0\u00a0\u0001J\u0014\u0010\u009e\u0001\u001a\u00020~2\t\u0010\u009f\u0001\u001a\u0004\u0018\u00010ZH\u0016J\u0014\u0010\u00a5\u0001\u001a\u00020~2\t\u0010\u009f\u0001\u001a\u0004\u0018\u00010\\H\u0016J\u0012\u0010\u00a6\u0001\u001a\u00020~2\u0007\u0010\u00a7\u0001\u001a\u00020$H\u0016J\t\u0010\u00a8\u0001\u001a\u00020~H\u0002J\t\u0010\u00a9\u0001\u001a\u00020~H\u0002R\u0014\u0010\t\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000e@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R$\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0011\"\u0004\u0008\u0015\u0010\u0016R0\u0010\u0017\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\n2\u000c\u0010\u0012\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\n8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0018\u0010\u0019\"\u0004\u0008\u001a\u0010\u001bR\u000e\u0010\u001c\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010%\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008&\u0010\u0011\"\u0004\u0008'\u0010\u0016R$\u0010(\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008)\u0010\u0011\"\u0004\u0008*\u0010\u0016R$\u0010+\u001a\u00020$2\u0006\u0010\u0012\u001a\u00020$@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010,\"\u0004\u0008-\u0010.R\u000e\u0010/\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u00100\u001a\u00020$2\u0006\u0010\u0012\u001a\u00020$@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00080\u0010,\"\u0004\u00081\u0010.R$\u00102\u001a\u00020$2\u0006\u0010\u0012\u001a\u00020$@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00082\u0010,\"\u0004\u00083\u0010.R$\u00104\u001a\u00020$2\u0006\u0010\u0012\u001a\u00020$@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00084\u0010,\"\u0004\u00085\u0010.R\u000e\u00106\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u00108\u001a\u00020$2\u0006\u0010\u0012\u001a\u00020$@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00088\u0010,\"\u0004\u00089\u0010.R\u000e\u0010:\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010;\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008<\u0010\u0011\"\u0004\u0008=\u0010\u0016R\u000e\u0010>\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R$\u0010?\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008@\u0010\u0011\"\u0004\u0008A\u0010\u0016R$\u0010B\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008C\u0010\u0011\"\u0004\u0008D\u0010\u0016R$\u0010E\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008F\u0010\u0011\"\u0004\u0008G\u0010\u0016R\u000e\u0010H\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020JX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020JX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R(\u0010O\u001a\u0004\u0018\u00010N2\u0008\u0010\u0012\u001a\u0004\u0018\u00010N@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008P\u0010Q\"\u0004\u0008R\u0010SR$\u0010T\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008U\u0010\u0011\"\u0004\u0008V\u0010\u0016R\u000e\u0010W\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010Y\u001a\u0004\u0018\u00010ZX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010[\u001a\u0004\u0018\u00010\\X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u00020^X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020`X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010a\u001a\u00020`X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010b\u001a\u00020`X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010c\u001a\u00020`X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010d\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010e\u001a\u00020fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010g\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008h\u0010\u0011\"\u0004\u0008i\u0010\u0016R$\u0010j\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008k\u0010\u0011\"\u0004\u0008l\u0010\u0016R\u000e\u0010m\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010n\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010o\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010p\u001a\u0004\u0018\u00010qX\u0082\u000e\u00a2\u0006\u0002\n\u0000R(\u0010s\u001a\u0004\u0018\u00010r2\u0008\u0010\u0012\u001a\u0004\u0018\u00010r8V@VX\u0096\u000e\u00a2\u0006\u000c\u001a\u0004\u0008t\u0010u\"\u0004\u0008v\u0010wR$\u0010x\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u000e@VX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008y\u0010\u0011\"\u0004\u0008z\u0010\u0016R\u000e\u0010{\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010|\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00ad\u0001"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "Landroid/view/View;",
    "Lcom/aigestudio/wheelpicker/IDebug;",
    "Lcom/aigestudio/wheelpicker/IWheelPicker;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
    "_data",
    "",
    "camera",
    "Landroid/graphics/Camera;",
    "<set-?>",
    "",
    "currentItemPosition",
    "getCurrentItemPosition",
    "()I",
    "value",
    "curtainColor",
    "getCurtainColor",
    "setCurtainColor",
    "(I)V",
    "data",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "downPointY",
    "drawnCenterX",
    "drawnCenterY",
    "drawnItemCount",
    "halfDrawnItemCount",
    "halfItemHeight",
    "halfWheelHeight",
    "hasSameWidth",
    "",
    "indicatorColor",
    "getIndicatorColor",
    "setIndicatorColor",
    "indicatorSize",
    "getIndicatorSize",
    "setIndicatorSize",
    "isAtmospheric",
    "()Z",
    "setAtmospheric",
    "(Z)V",
    "isClick",
    "isCurtain",
    "setCurtain",
    "isCurved",
    "setCurved",
    "isCyclic",
    "setCyclic",
    "isDebug",
    "isForceFinishScroll",
    "isIndicator",
    "setIndicator",
    "isScrolling",
    "itemAlign",
    "getItemAlign",
    "setItemAlign",
    "itemHeight",
    "itemSpace",
    "getItemSpace",
    "setItemSpace",
    "itemTextColor",
    "getItemTextColor",
    "setItemTextColor",
    "itemTextSize",
    "getItemTextSize",
    "setItemTextSize",
    "lastPointY",
    "matrixDepth",
    "Landroid/graphics/Matrix;",
    "matrixRotate",
    "maxFlingY",
    "maximumVelocity",
    "",
    "maximumWidthText",
    "getMaximumWidthText",
    "()Ljava/lang/String;",
    "setMaximumWidthText",
    "(Ljava/lang/String;)V",
    "maximumWidthTextPosition",
    "getMaximumWidthTextPosition",
    "setMaximumWidthTextPosition",
    "minFlingY",
    "minimumVelocity",
    "onItemSelectedListener",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;",
    "onWheelChangeListener",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;",
    "paint",
    "Landroid/graphics/Paint;",
    "rectCurrentItem",
    "Landroid/graphics/Rect;",
    "rectDrawn",
    "rectIndicatorFoot",
    "rectIndicatorHead",
    "scrollOffsetY",
    "scroller",
    "Landroid/widget/Scroller;",
    "selectedItemPosition",
    "getSelectedItemPosition",
    "setSelectedItemPosition",
    "selectedItemTextColor",
    "getSelectedItemTextColor",
    "setSelectedItemTextColor",
    "textMaxHeight",
    "textMaxWidth",
    "touchSlop",
    "tracker",
    "Landroid/view/VelocityTracker;",
    "Landroid/graphics/Typeface;",
    "typeface",
    "getTypeface",
    "()Landroid/graphics/Typeface;",
    "setTypeface",
    "(Landroid/graphics/Typeface;)V",
    "visibleItemCount",
    "getVisibleItemCount",
    "setVisibleItemCount",
    "wheelCenterX",
    "wheelCenterY",
    "computeCurrentItemRect",
    "",
    "computeDepth",
    "degree",
    "computeDistanceToEndPoint",
    "remainder",
    "computeDrawnCenter",
    "computeFlingLimitY",
    "computeIndicatorRect",
    "computeScroll",
    "computeSpace",
    "computeTextSize",
    "isPosInRang",
    "position",
    "measureSize",
    "mode",
    "sizeExpect",
    "sizeActual",
    "onDraw",
    "canvas",
    "Landroid/graphics/Canvas;",
    "onMeasure",
    "widthMeasureSpec",
    "heightMeasureSpec",
    "onSizeChanged",
    "w",
    "h",
    "oldW",
    "oldH",
    "onTouchEvent",
    "event",
    "Landroid/view/MotionEvent;",
    "setDebug",
    "setOnItemSelectedListener",
    "listener",
    "Lkotlin/Function3;",
    "Lkotlin/ParameterName;",
    "name",
    "picker",
    "",
    "setOnWheelChangeListener",
    "setSameWidth",
    "hasSameSize",
    "updateItemTextAlign",
    "updateVisibleItemCount",
    "Companion",
    "OnItemSelectedListener",
    "OnWheelChangeListener",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static $stable:I = 0

.field public final static ALIGN_CENTER:I = 0

.field public final static ALIGN_LEFT:I = 1

.field public final static ALIGN_RIGHT:I = 2

.field public final static Companion:Lcom/aigestudio/wheelpicker/WheelPicker$Companion;

.field public final static SCROLL_STATE_DRAGGING:I = 1

.field public final static SCROLL_STATE_IDLE:I = 0

.field public final static SCROLL_STATE_SCROLLING:I = 2

.field private final static TAG:Ljava/lang/String;

.field private _data:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
.end field

.field private final camera:Landroid/graphics/Camera;

.field private currentItemPosition:I

.field private curtainColor:I

.field private downPointY:I

.field private drawnCenterX:I

.field private drawnCenterY:I

.field private drawnItemCount:I

.field private halfDrawnItemCount:I

.field private halfItemHeight:I

.field private halfWheelHeight:I

.field private hasSameWidth:Z

.field private indicatorColor:I

.field private indicatorSize:I

.field private isAtmospheric:Z

.field private isClick:Z

.field private isCurtain:Z

.field private isCurved:Z

.field private isCyclic:Z

.field private isDebug:Z

.field private isForceFinishScroll:Z

.field private isIndicator:Z

.field private isScrolling:Z

.field private itemAlign:I

.field private itemHeight:I

.field private itemSpace:I

.field private itemTextColor:I

.field private itemTextSize:I

.field private lastPointY:I

.field private final matrixDepth:Landroid/graphics/Matrix;

.field private final matrixRotate:Landroid/graphics/Matrix;

.field private maxFlingY:I

.field private maximumVelocity:I

.field private maximumWidthText:Ljava/lang/String;

.field private maximumWidthTextPosition:I

.field private minFlingY:I

.field private minimumVelocity:I

.field private onItemSelectedListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;

.field private onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;

.field private final paint:Landroid/graphics/Paint;

.field private final rectCurrentItem:Landroid/graphics/Rect;

.field private final rectDrawn:Landroid/graphics/Rect;

.field private final rectIndicatorFoot:Landroid/graphics/Rect;

.field private final rectIndicatorHead:Landroid/graphics/Rect;

.field private scrollOffsetY:I

.field private final scroller:Landroid/widget/Scroller;

.field private selectedItemPosition:I

.field private selectedItemTextColor:I

.field private textMaxHeight:I

.field private textMaxWidth:I

.field private touchSlop:I

.field private tracker:Landroid/view/VelocityTracker;

.field private visibleItemCount:I

.field private wheelCenterX:I

.field private wheelCenterY:I

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/aigestudio/wheelpicker/WheelPicker$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/aigestudio/wheelpicker/WheelPicker;->Companion:Lcom/aigestudio/wheelpicker/WheelPicker$Companion;
    const/16 v0, 8
    sput v0, Lcom/aigestudio/wheelpicker/WheelPicker;->$stable:I
  .line 57
    const-string v0, "WheelPicker"
    sput-object v0, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p0, p1, v0, v1, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 10
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 60
    new-instance v0, Landroid/graphics/Paint;
    const/16 v1, 69
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
  .line 61
    new-instance v1, Landroid/widget/Scroller;
    invoke-direct { v1, p1 }, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
  .line 73
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
  .line 74
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectIndicatorHead:Landroid/graphics/Rect;
  .line 75
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectIndicatorFoot:Landroid/graphics/Rect;
  .line 76
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectCurrentItem:Landroid/graphics/Rect;
  .line 78
    new-instance v1, Landroid/graphics/Camera;
    invoke-direct { v1 }, Landroid/graphics/Camera;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
  .line 79
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
  .line 80
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixDepth:Landroid/graphics/Matrix;
    const/4 v1, 7
  .line 132
    iput v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->visibleItemCount:I
    const/4 v2, -1
  .line 167
    iput v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->selectedItemTextColor:I
    const/16 v3, 50
  .line 296
    iput v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minimumVelocity:I
    const/16 v3, 8000
  .line 297
    iput v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumVelocity:I
  .line 319
    iput v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumWidthTextPosition:I
    const/16 v3, 8
  .line 342
    iput v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->touchSlop:I
  .line 428
    sget-object v3, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker:[I
    invoke-virtual { p1, p2, v3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
    const-string v3, "obtainStyledAttributes(...)"
    invoke-static { p2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 429
    sget v3, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_data:I
    const/4 v4, 0
    invoke-virtual { p2, v3, v4 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v3
  .line 431
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    if-nez v3, :L0
  .line 432
    sget v3, Lcom/aigestudio/wheelpicker/R$array;->WheelArrayDefault:I
  :L0
  .line 431
    invoke-virtual { v5, v3 }, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    move-result-object v3
    const-string v5, "getStringArray(...)"
    invoke-static { v3, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 438
    invoke-static { v3 }, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v3
    iput-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->_data:Ljava/util/List;
  .line 441
    sget v3, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_item_text_size:I
  .line 442
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;
    move-result-object v5
    sget v6, Lcom/aigestudio/wheelpicker/R$dimen;->WheelItemTextSize:I
    invoke-virtual { v5, v6 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v5
  .line 440
    invoke-virtual { p2, v3, v5 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setItemTextSize(I)V
  .line 444
    sget v3, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_visible_item_count:I
    invoke-virtual { p2, v3, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setVisibleItemCount(I)V
  .line 445
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_selected_item_position:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  .line 446
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_same_width:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->hasSameWidth:Z
  .line 447
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_maximum_width_text_position:I
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    if-eq v1, v2, :L1
  .line 449
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setMaximumWidthTextPosition(I)V
  :L1
  .line 451
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_maximum_width_text:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 453
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setMaximumWidthText(Ljava/lang/String;)V
  :L2
  .line 455
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_selected_item_text_color:I
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemTextColor(I)V
  .line 456
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_item_text_color:I
    const v2, -7829368
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setItemTextColor(I)V
  .line 458
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_item_space:I
  .line 459
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/aigestudio/wheelpicker/R$dimen;->WheelItemSpace:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
  .line 457
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setItemSpace(I)V
  .line 461
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_cyclic:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setCyclic(Z)V
  .line 462
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_indicator:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setIndicator(Z)V
  .line 463
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_indicator_color:I
    const v2, -1166541
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setIndicatorColor(I)V
  .line 465
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_indicator_size:I
  .line 466
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/aigestudio/wheelpicker/R$dimen;->WheelIndicatorSize:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
  .line 464
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setIndicatorSize(I)V
  .line 468
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_curtain:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setCurtain(Z)V
  .line 469
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_curtain_color:I
    const v2, -1996488705
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setCurtainColor(I)V
  .line 470
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_atmospheric:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setAtmospheric(Z)V
  .line 471
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_curved:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setCurved(Z)V
  .line 472
    sget v1, Lcom/aigestudio/wheelpicker/R$styleable;->WheelPicker_wheel_item_align:I
    invoke-virtual { p2, v1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setItemAlign(I)V
  .line 473
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 475
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->updateVisibleItemCount()V
  .line 477
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getItemTextSize()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { v0, p2 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 479
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->updateItemTextAlign()V
  .line 481
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 483
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object p1
  .line 484
    invoke-virtual { p1 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result p2
    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minimumVelocity:I
  .line 485
    invoke-virtual { p1 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result p2
    iput p2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumVelocity:I
  .line 486
    invoke-virtual { p1 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->touchSlop:I
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
    const/4 p2, 0
  :L0
  .line 33
    invoke-direct { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private final computeCurrentItemRect()V
  .registers 7
  .line 620
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurtain()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemTextColor()I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L0
    return-void
  :L0
  .line 621
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectCurrentItem:Landroid/graphics/Rect;
  .line 622
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
    sub-int/2addr v2, v3
    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->right:I
  .line 623
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    iget v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
    add-int/2addr v4, v5
  .line 621
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method private final computeDepth(I)I
  .registers 8
  .line 781
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfWheelHeight:I
    int-to-double v0, v0
    int-to-double v2, p1
    invoke-static { v2, v3 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfWheelHeight:I
    int-to-double v4, p1
    mul-double/2addr v2, v4
    sub-double/2addr v0, v2
    double-to-int p1, v0
    return p1
.end method

.method private final computeDistanceToEndPoint(I)I
  .registers 4
  .line 908
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
    if-le v0, v1, :L2
  .line 909
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    if-gez v0, :L1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    neg-int v0, v0
  :L0
    sub-int/2addr v0, p1
    return v0
  :L1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    goto :L0
  :L2
    neg-int p1, p1
    return p1
.end method

.method private final computeDrawnCenter()V
  .registers 5
  .line 590
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getItemAlign()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 2
    if-eq v0, v1, :L1
    if-eq v0, v2, :L0
  .line 593
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterX:I
    goto :L2
  :L0
  .line 592
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->right:I
    goto :L2
  :L1
  .line 591
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
  :L2
  .line 590
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterX:I
  .line 595
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    int-to-float v0, v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1 }, Landroid/graphics/Paint;->ascent()F
    move-result v1
    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v3 }, Landroid/graphics/Paint;->descent()F
    move-result v3
    add-float/2addr v1, v3
    int-to-float v2, v2
    div-float/2addr v1, v2
    sub-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    return-void
.end method

.method private final computeFlingLimitY()V
  .registers 4
  .line 599
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v0
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    mul-int/2addr v0, v1
  .line 600
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic()Z
    move-result v1
    if-eqz v1, :L0
    const/high16 v1, -32768
    goto :L3
  :L0
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    neg-int v1, v1
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v2
    if-eqz v2, :L1
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    goto :L2
  :L1
    const/4 v2, 0
  :L2
    add-int/lit8 v2, v2, -1
    mul-int/2addr v1, v2
    add-int/2addr v1, v0
  :L3
    iput v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minFlingY:I
  .line 601
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic()Z
    move-result v1
    if-eqz v1, :L4
    const v0, 2147483647
  :L4
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maxFlingY:I
    return-void
.end method

.method private final computeIndicatorRect()V
  .registers 8
  .line 605
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isIndicator()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 606
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getIndicatorSize()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 607
    iget v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
    add-int v3, v1, v2
    sub-int/2addr v1, v2
  .line 609
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectIndicatorHead:Landroid/graphics/Rect;
  .line 610
    iget-object v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->left:I
    sub-int v5, v3, v0
  .line 611
    iget-object v6, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->right:I
    add-int/2addr v3, v0
  .line 609
    invoke-virtual { v2, v4, v5, v6, v3 }, Landroid/graphics/Rect;->set(IIII)V
  .line 613
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectIndicatorFoot:Landroid/graphics/Rect;
  .line 614
    iget-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->left:I
    sub-int v4, v1, v0
  .line 615
    iget-object v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->right:I
    add-int/2addr v1, v0
  .line 613
    invoke-virtual { v2, v3, v4, v5, v1 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method private final computeSpace(I)I
  .registers 6
    int-to-double v0, p1
  .line 777
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfWheelHeight:I
    int-to-double v2, p1
    mul-double/2addr v0, v2
    double-to-int p1, v0
    return p1
.end method

.method private final computeTextSize()V
  .registers 4
    const/4 v0, 0
  .line 498
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
  .line 499
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxHeight:I
  .line 500
    iget-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->hasSameWidth:Z
    if-eqz v1, :L0
  .line 501
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
    goto :L4
  :L0
  .line 502
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getMaximumWidthTextPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isPosInRang(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 503
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getMaximumWidthTextPosition()I
    move-result v2
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
    goto :L4
  :L1
  .line 504
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getMaximumWidthText()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
  .line 505
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getMaximumWidthText()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
    goto :L4
  :L2
  .line 507
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L4
    check-cast v0, Ljava/lang/Iterable;
  .line 1074
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
  .line 508
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
  .line 509
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v2, v1 }, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F
    move-result v1
    float-to-int v1, v1
  .line 510
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iput v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
    goto :L3
  :L4
  .line 513
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;
    move-result-object v0
  .line 514
    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F
    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->top:F
    sub-float/2addr v1, v0
    float-to-int v0, v1
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxHeight:I
    return-void
.end method

.method private final isPosInRang(I)Z
  .registers 4
    const/4 v0, 0
    if-ltz p1, :L2
  .line 773
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L0
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    goto :L1
  :L0
    move v1, v0
  :L1
    if-ge p1, v1, :L2
    const/4 p1, 1
    return p1
  :L2
    return v0
.end method

.method private final measureSize(III)I
  .registers 5
    const/high16 v0, 16384
    if-ne p1, v0, :L0
    return p2
  :L0
    const/high16 v0, -32768
    if-ne p1, v0, :L1
  .line 556
    invoke-static { p3, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    return p1
  :L1
    return p3
.end method

.method private final updateItemTextAlign()V
  .registers 3
  .line 518
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getItemAlign()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
  .line 521
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
    return-void
  :L0
  .line 520
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
    return-void
  :L1
  .line 519
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
    return-void
.end method

.method private final updateVisibleItemCount()V
  .registers 3
  .line 490
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result v0
    const/4 v1, 2
    if-lt v0, v1, :L1
  .line 492
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result v0
    rem-int/2addr v0, v1
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result v0
    add-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setVisibleItemCount(I)V
  :L0
  .line 493
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result v0
    add-int/2addr v0, v1
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnItemCount:I
  .line 494
    div-int/2addr v0, v1
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfDrawnItemCount:I
    return-void
  :L1
  .line 490
    new-instance v0, Ljava/lang/ArithmeticException;
    const-string v1, "Wheel's visible item count can not be less than 2!"
    invoke-direct { v0, v1 }, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public computeScroll()V
  .registers 7
  .line 916
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isForceFinishScroll:Z
    if-eqz v0, :L0
    goto/16 :L9
  :L0
  .line 918
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->computeScrollOffset()Z
    move-result v0
    if-eqz v0, :L2
  .line 919
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v0, :L1
    const/4 v1, 2
    invoke-interface { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelScrollStateChanged(I)V
  :L1
  .line 920
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getCurrY()I
    move-result v0
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  .line 921
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->postInvalidate()V
    return-void
  :L2
  .line 924
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isScrolling:Z
    if-eqz v0, :L9
    const/4 v0, 0
  .line 925
    iput-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isScrolling:Z
  .line 926
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L3
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    goto :L4
  :L3
    move v1, v0
  :L4
    if-lez v1, :L8
  .line 928
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    neg-int v2, v2
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    div-int/2addr v2, v3
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v3
    add-int/2addr v2, v3
    rem-int/2addr v2, v1
    if-gez v2, :L5
    add-int/2addr v2, v1
  :L5
  .line 930
    iget-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    if-eqz v1, :L6
    sget-object v1, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const/16 v4, 58
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v5
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v5, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v1, v3 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L6
  .line 932
    iput v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->currentItemPosition:I
  .line 933
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onItemSelectedListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
    if-eqz v1, :L7
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v3
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v3, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    invoke-interface { v1, p0, v3, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;->onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  :L7
  .line 934
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v1, :L8
    invoke-interface { v1, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelSelected(I)V
  :L8
  .line 936
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v1, :L9
    invoke-interface { v1, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelScrollStateChanged(I)V
  :L9
    return-void
.end method

.method public final getCurrentItemPosition()I
  .registers 2
  .line 284
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->currentItemPosition:I
    return v0
.end method

.method public getCurtainColor()I
  .registers 2
  .line 216
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->curtainColor:I
    return v0
.end method

.method public getData()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 94
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->_data:Ljava/util/List;
    return-object v0
.end method

.method public getIndicatorColor()I
  .registers 2
  .line 205
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->indicatorColor:I
    return v0
.end method

.method public getIndicatorSize()I
  .registers 2
  .line 193
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->indicatorSize:I
    return v0
.end method

.method public getItemAlign()I
  .registers 2
  .line 239
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemAlign:I
    return v0
.end method

.method public getItemSpace()I
  .registers 2
  .line 227
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemSpace:I
    return v0
.end method

.method public getItemTextColor()I
  .registers 2
  .line 161
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemTextColor:I
    return v0
.end method

.method public getItemTextSize()I
  .registers 2
  .line 179
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemTextSize:I
    return v0
.end method

.method public getMaximumWidthText()Ljava/lang/String;
  .registers 2
  .line 117
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumWidthText:Ljava/lang/String;
    return-object v0
.end method

.method public getMaximumWidthTextPosition()I
  .registers 2
  .line 319
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumWidthTextPosition:I
    return v0
.end method

.method public getSelectedItemPosition()I
  .registers 2
  .line 263
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->selectedItemPosition:I
    return v0
.end method

.method public getSelectedItemTextColor()I
  .registers 2
  .line 167
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->selectedItemTextColor:I
    return v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
  .registers 2
  .line 979
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v0
    return-object v0
.end method

.method public getVisibleItemCount()I
  .registers 2
  .line 132
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->visibleItemCount:I
    return v0
.end method

.method public hasSameWidth()Z
  .registers 2
  .line 953
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->hasSameWidth:Z
    return v0
.end method

.method public isAtmospheric()Z
  .registers 2
  .line 380
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isAtmospheric:Z
    return v0
.end method

.method public isCurtain()Z
  .registers 2
  .line 368
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurtain:Z
    return v0
.end method

.method public isCurved()Z
  .registers 2
  .line 403
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved:Z
    return v0
.end method

.method public isCyclic()Z
  .registers 2
  .line 391
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic:Z
    return v0
.end method

.method public isIndicator()Z
  .registers 2
  .line 356
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isIndicator:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    const-string v2, "canvas"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 628
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v2, :L0
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    invoke-interface { v2, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelScrolled(I)V
  :L0
  .line 630
    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    if-nez v2, :L1
    goto/16 :L31
  :L1
  .line 632
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    neg-int v3, v3
    div-int/2addr v3, v2
    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfDrawnItemCount:I
    sub-int v7, v3, v2
  .line 633
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v2
    add-int/2addr v2, v7
  .line 634
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfDrawnItemCount:I
    neg-int v3, v3
    move v8, v2
    move v9, v3
  :L2
  .line 636
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v2
    add-int/2addr v2, v7
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnItemCount:I
    add-int/2addr v2, v3
    if-ge v8, v2, :L28
  .line 638
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic()Z
    move-result v2
    if-eqz v2, :L6
  .line 639
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v2
    if-eqz v2, :L3
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    goto :L4
  :L3
    const/4 v2, 0
  :L4
    if-lez v2, :L7
  .line 641
    rem-int v4, v8, v2
    if-gez v4, :L5
    add-int/2addr v4, v2
  :L5
  .line 643
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v2, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    goto :L8
  :L6
  .line 646
    invoke-direct { v0, v8 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isPosInRang(I)Z
    move-result v2
    if-eqz v2, :L7
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v2, v8 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    goto :L8
  :L7
  .line 648
    const-string v2, ""
  :L8
    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getItemTextColor()I
    move-result v5
    invoke-virtual { v4, v5 }, Landroid/graphics/Paint;->setColor(I)V
  .line 649
    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v4, v5 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 650
    iget v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    iget v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    mul-int v6, v9, v5
    add-int/2addr v4, v6
  .line 651
    iget v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    rem-int/2addr v6, v5
    add-int/2addr v4, v6
  .line 654
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved()Z
    move-result v5
    const/4 v6, -1
    const/high16 v10, 16256
    if-eqz v5, :L17
  .line 655
    iget v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    sub-int v11, v5, v4
    invoke-static { v11 }, Ljava/lang/Math;->abs(I)I
    move-result v11
    sub-int/2addr v5, v11
  .line 656
    iget-object v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v11, v11, Landroid/graphics/Rect;->top:I
    sub-int/2addr v5, v11
    int-to-float v5, v5
    mul-float/2addr v5, v10
    iget v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    iget-object v12, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v12, v12, Landroid/graphics/Rect;->top:I
    sub-int/2addr v11, v12
    int-to-float v11, v11
    div-float/2addr v5, v11
  .line 659
    iget v11, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    const/4 v12, 1
    if-le v4, v11, :L9
    move v11, v12
    goto :L11
  :L9
    if-ge v4, v11, :L10
    move v11, v6
    goto :L11
  :L10
    const/4 v11, 0
  :L11
    int-to-float v13, v12
    sub-float/2addr v13, v5
    neg-float v5, v13
    const/16 v13, 90
    int-to-float v13, v13
    mul-float/2addr v5, v13
    int-to-float v11, v11
    mul-float/2addr v5, v11
    const/high16 v11, -15692
    cmpg-float v13, v5, v11
    if-gez v13, :L12
    move v5, v11
  :L12
    const/high16 v11, 17076
    cmpl-float v13, v5, v11
    if-lez v13, :L13
    move v5, v11
  :L13
    float-to-int v11, v5
  .line 664
    invoke-direct { v0, v11 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeSpace(I)I
    move-result v13
  .line 666
    iget v14, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterX:I
  .line 667
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getItemAlign()I
    move-result v15
    if-eq v15, v12, :L15
    const/4 v12, 2
    if-eq v15, v12, :L14
    goto :L16
  :L14
  .line 669
    iget-object v12, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v14, v12, Landroid/graphics/Rect;->right:I
    goto :L16
  :L15
  .line 668
    iget-object v12, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v14, v12, Landroid/graphics/Rect;->left:I
  :L16
  .line 671
    iget v12, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    sub-int/2addr v12, v13
  .line 673
    iget-object v15, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    invoke-virtual { v15 }, Landroid/graphics/Camera;->save()V
  .line 674
    iget-object v15, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    invoke-virtual { v15, v5 }, Landroid/graphics/Camera;->rotateX(F)V
  .line 675
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    iget-object v15, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    invoke-virtual { v5, v15 }, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V
  .line 676
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    invoke-virtual { v5 }, Landroid/graphics/Camera;->restore()V
  .line 677
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    int-to-float v14, v14
    neg-float v15, v14
    int-to-float v12, v12
    neg-float v3, v12
    invoke-virtual { v5, v15, v3 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 678
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    invoke-virtual { v5, v14, v12 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 680
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    invoke-virtual { v5 }, Landroid/graphics/Camera;->save()V
  .line 681
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    invoke-direct { v0, v11 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeDepth(I)I
    move-result v11
    int-to-float v11, v11
    move/from16 v16, v10
    const/4 v10, 0
    invoke-virtual { v5, v10, v10, v11 }, Landroid/graphics/Camera;->translate(FFF)V
  .line 682
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    iget-object v10, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixDepth:Landroid/graphics/Matrix;
    invoke-virtual { v5, v10 }, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V
  .line 683
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->camera:Landroid/graphics/Camera;
    invoke-virtual { v5 }, Landroid/graphics/Camera;->restore()V
  .line 684
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixDepth:Landroid/graphics/Matrix;
    invoke-virtual { v5, v15, v3 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 685
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixDepth:Landroid/graphics/Matrix;
    invoke-virtual { v3, v14, v12 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 687
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixDepth:Landroid/graphics/Matrix;
    invoke-virtual { v3, v5 }, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z
    goto :L18
  :L17
    move/from16 v16, v10
    const/4 v13, 0
  :L18
  .line 689
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isAtmospheric()Z
    move-result v3
    if-eqz v3, :L20
  .line 691
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    sub-int v5, v3, v4
    invoke-static { v5 }, Ljava/lang/Math;->abs(I)I
    move-result v5
    sub-int/2addr v3, v5
    int-to-float v3, v3
    mul-float v3, v3, v16
    iget v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    int-to-float v5, v5
    div-float/2addr v3, v5
    const/16 v5, 255
    int-to-float v5, v5
    mul-float/2addr v3, v5
    float-to-int v3, v3
    if-gez v3, :L19
    const/4 v3, 0
  :L19
  .line 693
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v5, v3 }, Landroid/graphics/Paint;->setAlpha(I)V
  :L20
  .line 695
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved()Z
    move-result v3
    if-eqz v3, :L21
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterY:I
    sub-int v4, v3, v13
  :L21
  .line 697
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemTextColor()I
    move-result v3
    if-eq v3, v6, :L24
  .line 698
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
  .line 699
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved()Z
    move-result v3
    if-eqz v3, :L22
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    invoke-virtual { v1, v3 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  :L22
  .line 702
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectCurrentItem:Landroid/graphics/Rect;
    invoke-virtual { v1, v3 }, Landroid/graphics/Canvas;->clipOutRect(Landroid/graphics/Rect;)Z
  .line 708
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterX:I
    int-to-float v3, v3
    int-to-float v4, v4
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 709
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->restore()V
  .line 711
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemTextColor()I
    move-result v5
    invoke-virtual { v3, v5 }, Landroid/graphics/Paint;->setColor(I)V
  .line 712
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
  .line 713
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved()Z
    move-result v3
    if-eqz v3, :L23
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    invoke-virtual { v1, v3 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  :L23
  .line 714
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectCurrentItem:Landroid/graphics/Rect;
    invoke-virtual { v1, v3 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z
  .line 715
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterX:I
    int-to-float v3, v3
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 716
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->restore()V
    goto :L26
  :L24
  .line 718
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
  .line 719
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { v1, v3 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z
  .line 720
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved()Z
    move-result v3
    if-eqz v3, :L25
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->matrixRotate:Landroid/graphics/Matrix;
    invoke-virtual { v1, v3 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  :L25
  .line 721
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->drawnCenterX:I
    int-to-float v3, v3
    int-to-float v4, v4
    iget-object v5, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V
  .line 722
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->restore()V
  :L26
  .line 724
    iget-boolean v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    if-eqz v2, :L27
  .line 725
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
  .line 726
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { v1, v2 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z
  .line 727
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    const v3, -1166541
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 728
    iget v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    iget v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    mul-int/2addr v3, v9
    add-int v10, v2, v3
  .line 730
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    int-to-float v3, v10
  .line 731
    iget-object v4, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->right:I
    int-to-float v4, v4
    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    move v5, v3
  .line 729
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 733
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    const v2, -13421586
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 734
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 735
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
    sub-int/2addr v10, v1
  .line 737
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    int-to-float v2, v1
    int-to-float v3, v10
  .line 738
    iget-object v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->right:I
    int-to-float v4, v1
    iget v1, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    add-int/2addr v10, v1
    int-to-float v5, v10
    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
  .line 736
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 740
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->restore()V
  :L27
    add-int/lit8 v8, v8, 1
    add-int/lit8 v9, v9, 1
    goto/16 :L2
  :L28
  .line 745
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurtain()Z
    move-result v2
    if-eqz v2, :L29
  .line 746
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurtainColor()I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 747
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 748
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectCurrentItem:Landroid/graphics/Rect;
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L29
  .line 750
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isIndicator()Z
    move-result v2
    if-eqz v2, :L30
  .line 751
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getIndicatorColor()I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 752
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 753
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectIndicatorHead:Landroid/graphics/Rect;
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  .line 754
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectIndicatorFoot:Landroid/graphics/Rect;
    iget-object v3, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L30
  .line 756
    iget-boolean v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    if-eqz v2, :L31
  .line 757
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    const v3, 1144254003
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 758
    iget-object v2, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 759
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I
    move-result v2
    int-to-float v4, v2
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I
    move-result v2
    int-to-float v5, v2
    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    const/4 v2, 0
    const/4 v3, 0
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 760
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I
    move-result v1
    int-to-float v4, v1
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I
    move-result v1
    int-to-float v5, v1
    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 762
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I
    move-result v1
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v2, v1
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I
    move-result v1
    int-to-float v4, v1
  .line 763
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I
    move-result v1
    int-to-float v5, v1
    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
  .line 761
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  .line 766
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I
    move-result v1
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v3, v1
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I
    move-result v1
    int-to-float v4, v1
  .line 767
    invoke-virtual { v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I
    move-result v1
    int-to-float v5, v1
    iget-object v6, v0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    const/4 v2, 0
    move-object/from16 v1, p1
  .line 765
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L31
    return-void
.end method

.method protected onMeasure(II)V
  .registers 12
  .line 526
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 527
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 529
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 530
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
  .line 532
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxWidth:I
  .line 533
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->textMaxHeight:I
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result v4
    mul-int/2addr v3, v4
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getItemSpace()I
    move-result v4
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result v5
    add-int/lit8 v5, v5, -1
    mul-int/2addr v4, v5
    add-int/2addr v3, v4
  .line 535
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved()Z
    move-result v4
    if-eqz v4, :L0
    mul-int/lit8 v3, v3, 2
    int-to-double v3, v3
    const-wide v5, 4614256656552045848L
    div-double/2addr v3, v5
    double-to-int v3, v3
  :L0
  .line 538
    iget-boolean v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    const/16 v5, 41
    const/16 v6, 58
    if-eqz v4, :L1
    sget-object v4, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "Wheel's content size is ("
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-static { v4, v7 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 540
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I
    move-result v4
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I
    move-result v7
    add-int/2addr v4, v7
    add-int/2addr v2, v4
  .line 541
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I
    move-result v4
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I
    move-result v7
    add-int/2addr v4, v7
    add-int/2addr v3, v4
  .line 542
    iget-boolean v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    if-eqz v4, :L2
    sget-object v4, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "Wheel's size is ("
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v4, v5 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 544
    invoke-direct { p0, v0, p1, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->measureSize(III)I
    move-result p1
  .line 545
    invoke-direct { p0, v1, p2, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->measureSize(III)I
    move-result p2
  .line 547
    invoke-virtual { p0, p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setMeasuredDimension(II)V
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 7
  .line 562
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
  .line 563
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingLeft()I
    move-result p2
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingTop()I
    move-result p3
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getWidth()I
    move-result p4
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingRight()I
    move-result v0
    sub-int/2addr p4, v0
  .line 564
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
  .line 562
    invoke-virtual { p1, p2, p3, p4, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 566
    iget-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    if-eqz p1, :L0
  .line 567
    sget-object p1, Lcom/aigestudio/wheelpicker/WheelPicker;->TAG:Ljava/lang/String;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Wheel's drawn rect size is ("
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object p3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { p3 }, Landroid/graphics/Rect;->width()I
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const/16 p3, 58
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 568
    iget-object p4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { p4 }, Landroid/graphics/Rect;->height()I
    move-result p4
  .line 567
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 568
    const-string p4, ") and location is ("
  .line 567
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 568
    iget-object p4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget p4, p4, Landroid/graphics/Rect;->left:I
  .line 567
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 569
    iget-object p3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    iget p3, p3, Landroid/graphics/Rect;->top:I
  .line 567
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const/16 p3, 41
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  .line 566
    invoke-static { p1, p2 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 572
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { p1 }, Landroid/graphics/Rect;->centerX()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterX:I
  .line 573
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { p1 }, Landroid/graphics/Rect;->centerY()I
    move-result p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
  .line 575
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeDrawnCenter()V
  .line 577
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result p1
    div-int/lit8 p1, p1, 2
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfWheelHeight:I
  .line 579
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->rectDrawn:Landroid/graphics/Rect;
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result p1
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getVisibleItemCount()I
    move-result p2
    div-int/2addr p1, p2
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
  .line 580
    div-int/lit8 p1, p1, 2
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
  .line 582
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeFlingLimitY()V
  .line 584
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeIndicatorRect()V
  .line 586
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeCurrentItemRect()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 15
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 785
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 786
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
  :L0
  .line 788
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L1
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L1
  .line 790
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L24
    const/4 v3, 0
    if-eq v0, v1, :L8
    const/4 v4, 2
    if-eq v0, v4, :L5
    const/4 p1, 3
    if-eq v0, p1, :L2
    goto/16 :L35
  :L2
  .line 899
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    if-eqz p1, :L3
    invoke-interface { p1, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L3
  .line 900
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-eqz p1, :L4
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->recycle()V
  :L4
  .line 901
    iput-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    goto/16 :L35
  :L5
  .line 828
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->downPointY:I
    int-to-float v0, v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    sub-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->touchSlop:I
    int-to-float v3, v3
    cmpg-float v0, v0, v3
    if-gez v0, :L6
  .line 829
    iput-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isClick:Z
    goto/16 :L35
  :L6
  .line 831
    iput-boolean v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isClick:Z
  .line 832
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v0, :L7
    invoke-interface { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelScrollStateChanged(I)V
  :L7
  .line 834
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->lastPointY:I
    int-to-float v2, v2
    sub-float/2addr v0, v2
  .line 835
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const/high16 v3, 16256
    cmpl-float v2, v2, v3
    if-ltz v2, :L35
  .line 836
    iget v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    float-to-int v0, v0
    add-int/2addr v2, v0
    iput v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  .line 837
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->lastPointY:I
  .line 838
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    goto/16 :L35
  :L8
  .line 843
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L9
    invoke-interface { v0, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L9
  .line 844
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isClick:Z
    if-nez v0, :L18
  .line 845
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-eqz p1, :L10
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumVelocity:I
    int-to-float v0, v0
    const/16 v4, 1000
    invoke-virtual { p1, v4, v0 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  :L10
  .line 847
    iput-boolean v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isForceFinishScroll:Z
  .line 848
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-eqz p1, :L11
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result p1
    float-to-int p1, p1
    move v8, p1
    goto :L12
  :L11
    move v8, v2
  :L12
  .line 849
    invoke-static { v8 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minimumVelocity:I
    if-le p1, v0, :L13
  .line 850
    iget-object v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    iget v6, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    iget v11, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minFlingY:I
    iget v12, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maxFlingY:I
    const/4 v5, 0
    const/4 v7, 0
    const/4 v9, 0
    const/4 v10, 0
    invoke-virtual/range { v4 .. v12 }, Landroid/widget/Scroller;->fling(IIIIIIII)V
  .line 851
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { p1 }, Landroid/widget/Scroller;->getFinalY()I
    move-result v0
  .line 852
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { v2 }, Landroid/widget/Scroller;->getFinalY()I
    move-result v2
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    rem-int/2addr v2, v4
    invoke-direct { p0, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeDistanceToEndPoint(I)I
    move-result v2
    add-int/2addr v0, v2
  .line 851
    invoke-virtual { p1, v0 }, Landroid/widget/Scroller;->setFinalY(I)V
    goto :L14
  :L13
  .line 854
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
  .line 855
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  .line 856
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    rem-int v4, v0, v4
    invoke-direct { p0, v4 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeDistanceToEndPoint(I)I
    move-result v4
  .line 854
    invoke-virtual { p1, v2, v0, v2, v4 }, Landroid/widget/Scroller;->startScroll(IIII)V
  :L14
  .line 859
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic()Z
    move-result p1
    if-nez p1, :L16
  .line 860
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { p1 }, Landroid/widget/Scroller;->getFinalY()I
    move-result p1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maxFlingY:I
    if-le p1, v0, :L15
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { p1, v0 }, Landroid/widget/Scroller;->setFinalY(I)V
    goto :L16
  :L15
  .line 861
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { p1 }, Landroid/widget/Scroller;->getFinalY()I
    move-result p1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minFlingY:I
    if-ge p1, v0, :L16
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { p1, v0 }, Landroid/widget/Scroller;->setFinalY(I)V
  :L16
  .line 866
    iput-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isScrolling:Z
  .line 867
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
  .line 869
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-eqz p1, :L17
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->recycle()V
  :L17
  .line 870
    iput-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    goto/16 :L35
  :L18
  .line 872
    iget-boolean v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isForceFinishScroll:Z
  .line 873
    iput-boolean v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isForceFinishScroll:Z
    if-nez v0, :L22
  .line 874
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    if-lez v0, :L22
  .line 875
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->wheelCenterY:I
    int-to-float v0, v0
    sub-float/2addr p1, v0
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->halfItemHeight:I
    int-to-float v0, v0
    add-float/2addr p1, v0
    float-to-double v4, p1
    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    int-to-double v6, p1
    div-double/2addr v4, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v4
    double-to-int p1, v4
    if-eqz p1, :L22
    neg-int p1, p1
  .line 877
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    mul-int/2addr p1, v0
  .line 878
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic()Z
    move-result v0
    if-nez v0, :L21
  .line 879
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    add-int v4, v0, p1
  .line 880
    iget v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minFlingY:I
    if-ge v4, v5, :L20
  :L19
    sub-int p1, v5, v0
    goto :L21
  :L20
  .line 882
    iget v5, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maxFlingY:I
    if-le v4, v5, :L21
    goto :L19
  :L21
    if-eqz p1, :L22
  .line 888
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    invoke-virtual { v0, v2, v4, v2, p1 }, Landroid/widget/Scroller;->startScroll(IIII)V
  .line 889
    iput-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isScrolling:Z
  .line 890
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
  :L22
  .line 894
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    if-eqz p1, :L23
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->recycle()V
  :L23
  .line 895
    iput-object v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->tracker:Landroid/view/VelocityTracker;
    goto/16 :L35
  :L24
  .line 792
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L25
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L25
  .line 793
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->isFinished()Z
    move-result v0
    if-nez v0, :L34
  .line 794
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->abortAnimation()V
  .line 795
    iput-boolean v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isForceFinishScroll:Z
  .line 798
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    rem-int/2addr v0, v3
  .line 799
    invoke-direct { p0, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeDistanceToEndPoint(I)I
    move-result v0
    if-eqz v0, :L27
  .line 801
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    add-int/2addr v3, v0
    iput v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  .line 803
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic()Z
    move-result v0
    if-nez v0, :L26
  .line 804
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->minFlingY:I
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maxFlingY:I
    invoke-static { v0, v3, v4 }, Lkotlin/ranges/RangesKt;->coerceIn(III)I
    move-result v0
    iput v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  :L26
  .line 806
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
  :L27
  .line 810
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L28
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    goto :L29
  :L28
    move v0, v2
  :L29
    if-lez v0, :L33
  .line 812
    iget v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
    neg-int v3, v3
    iget v4, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemHeight:I
    div-int/2addr v3, v4
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v4
    add-int/2addr v3, v4
    rem-int/2addr v3, v0
    if-gez v3, :L30
    add-int/2addr v3, v0
  :L30
  .line 815
    iput v3, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->currentItemPosition:I
  .line 816
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onItemSelectedListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
    if-eqz v0, :L31
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v4
    invoke-static { v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v4, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-interface { v0, p0, v4, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;->onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  :L31
  .line 817
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v0, :L32
    invoke-interface { v0, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelSelected(I)V
  :L32
  .line 818
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    if-eqz v0, :L33
    invoke-interface { v0, v2 }, Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;->onWheelScrollStateChanged(I)V
  :L33
  .line 821
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
  :L34
  .line 823
    iput-boolean v2, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isScrolling:Z
  .line 824
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->lastPointY:I
  .line 825
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->downPointY:I
  :L35
    return v1
.end method

.method public setAtmospheric(Z)V
  .registers 2
  .line 382
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isAtmospheric:Z
  .line 383
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setCurtain(Z)V
  .registers 2
  .line 370
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurtain:Z
  .line 371
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeCurrentItemRect()V
  .line 372
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setCurtainColor(I)V
  .registers 2
  .line 218
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->curtainColor:I
  .line 219
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setCurved(Z)V
  .registers 2
  .line 405
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isCurved:Z
  .line 406
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 407
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setCyclic(Z)V
  .registers 2
  .line 393
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isCyclic:Z
  .line 394
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeFlingLimitY()V
  .line 395
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;)V"
    }
  .end annotation
  .registers 4
    if-eqz p1, :L3
  .line 97
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->_data:Ljava/util/List;
  .line 99
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v0
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-gt v0, v1, :L1
    iget v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->currentItemPosition:I
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-le v0, v1, :L0
    goto :L1
  :L0
  .line 103
    iget p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->currentItemPosition:I
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
    goto :L2
  :L1
  .line 100
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    add-int/lit8 p1, p1, -1
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  :L2
    const/4 p1, 0
  .line 105
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  .line 106
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 107
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeFlingLimitY()V
  .line 108
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 109
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
  :L3
  .line 96
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "WheelPicker's data can not be null!"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setDebug(Z)V
  .registers 2
  .line 942
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isDebug:Z
    return-void
.end method

.method public setIndicator(Z)V
  .registers 2
  .line 358
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->isIndicator:Z
  .line 359
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeIndicatorRect()V
  .line 360
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setIndicatorColor(I)V
  .registers 2
  .line 207
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->indicatorColor:I
  .line 208
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setIndicatorSize(I)V
  .registers 2
  .line 195
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->indicatorSize:I
  .line 196
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeIndicatorRect()V
  .line 197
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setItemAlign(I)V
  .registers 2
  .line 241
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemAlign:I
  .line 242
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->updateItemTextAlign()V
  .line 243
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeDrawnCenter()V
  .line 244
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setItemSpace(I)V
  .registers 2
  .line 229
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemSpace:I
  .line 230
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 231
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setItemTextColor(I)V
  .registers 2
  .line 163
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemTextColor:I
  .line 164
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setItemTextSize(I)V
  .registers 3
  .line 181
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->itemTextSize:I
  .line 182
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 183
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 184
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 185
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setMaximumWidthText(Ljava/lang/String;)V
  .registers 2
    if-eqz p1, :L0
  .line 120
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumWidthText:Ljava/lang/String;
  .line 121
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 122
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 123
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
  :L0
    return-void
.end method

.method public setMaximumWidthTextPosition(I)V
  .registers 3
  .line 321
    invoke-direct { p0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->isPosInRang(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 322
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->maximumWidthTextPosition:I
  .line 323
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 324
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 325
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
  :L0
    return-void
.end method

.method public setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
  .registers 2
  .line 961
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onItemSelectedListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
    return-void
.end method

.method public final setOnItemSelectedListener(Lkotlin/jvm/functions/Function3;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Ljava/lang/Object;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "listener"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 971
    new-instance v0, Lcom/aigestudio/wheelpicker/WheelPicker$setOnItemSelectedListener$1;
    invoke-direct { v0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker$setOnItemSelectedListener$1;-><init>(Lkotlin/jvm/functions/Function3;)V
    check-cast v0, Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
    invoke-virtual { p0, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
    return-void
.end method

.method public setOnWheelChangeListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;)V
  .registers 2
  .line 957
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->onWheelChangeListener:Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;
    return-void
.end method

.method public setSameWidth(Z)V
  .registers 2
  .line 946
    iput-boolean p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->hasSameWidth:Z
  .line 947
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 948
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 949
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setSelectedItemPosition(I)V
  .registers 4
  .line 266
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    goto :L1
  :L0
    move v0, v1
  :L1
    if-lez v0, :L2
    add-int/lit8 v0, v0, -1
  .line 268
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(II)I
    move-result p1
  .line 269
    invoke-static { p1, v1 }, Ljava/lang/Math;->max(II)I
    move-result p1
  :L2
  .line 271
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->selectedItemPosition:I
  .line 272
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->currentItemPosition:I
  .line 273
    iput v1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->scrollOffsetY:I
  .line 274
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeFlingLimitY()V
  .line 275
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 276
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setSelectedItemTextColor(I)V
  .registers 2
  .line 169
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->selectedItemTextColor:I
  .line 170
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeCurrentItemRect()V
  .line 171
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 981
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 982
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->computeTextSize()V
  .line 983
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
  .line 984
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->invalidate()V
    return-void
.end method

.method public setVisibleItemCount(I)V
  .registers 2
  .line 134
    iput p1, p0, Lcom/aigestudio/wheelpicker/WheelPicker;->visibleItemCount:I
  .line 135
    invoke-direct { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->updateVisibleItemCount()V
  .line 136
    invoke-virtual { p0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->requestLayout()V
    return-void
.end method
