.class public Lcn/jzvd/JzvdStd;
.super Lcn/jzvd/Jzvd;
.source "JzvdStd.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;
  }
.end annotation

.field protected static DISMISS_CONTROL_VIEW_TIMER:Ljava/util/Timer;

.field public static LAST_GET_BATTERYLEVEL_PERCENT:I = 70

.field public static LAST_GET_BATTERYLEVEL_TIME:J

.field public backButton:Landroid/widget/ImageView;

.field public battertReceiver:Landroid/content/BroadcastReceiver;

.field public batteryLevel:Landroid/widget/ImageView;

.field public batteryTimeLayout:Landroid/widget/LinearLayout;

.field public bottomProgressBar:Landroid/widget/ProgressBar;

.field public clarity:Landroid/widget/TextView;

.field public clarityPopWindow:Landroid/widget/PopupWindow;

.field protected delayTask:Ljava/util/ArrayDeque;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayDeque<",
      "Ljava/lang/Runnable;",
      ">;"
    }
  .end annotation
.end field

.field protected gestureDetector:Landroid/view/GestureDetector;

.field public loadingProgressBar:Landroid/widget/ProgressBar;

.field protected mBrightnessDialog:Landroid/app/Dialog;

.field protected mDialogBrightnessProgressBar:Landroid/widget/ProgressBar;

.field protected mDialogBrightnessTextView:Landroid/widget/TextView;

.field protected mDialogIcon:Landroid/widget/ImageView;

.field protected mDialogProgressBar:Landroid/widget/ProgressBar;

.field protected mDialogSeekTime:Landroid/widget/TextView;

.field protected mDialogTotalTime:Landroid/widget/TextView;

.field protected mDialogVolumeImageView:Landroid/widget/ImageView;

.field protected mDialogVolumeProgressBar:Landroid/widget/ProgressBar;

.field protected mDialogVolumeTextView:Landroid/widget/TextView;

.field protected mDismissControlViewTimerTask:Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;

.field protected mIsWifi:Z

.field protected mProgressDialog:Landroid/app/Dialog;

.field public mRetryBtn:Landroid/widget/TextView;

.field public mRetryLayout:Landroid/widget/LinearLayout;

.field protected mVolumeDialog:Landroid/app/Dialog;

.field public posterImageView:Landroid/widget/ImageView;

.field public replayTextView:Landroid/widget/TextView;

.field public tinyBackImageView:Landroid/widget/ImageView;

.field public titleTextView:Landroid/widget/TextView;

.field public videoCurrentTime:Landroid/widget/TextView;

.field public wifiReceiver:Landroid/content/BroadcastReceiver;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
  .line 107
    invoke-direct { p0, p1 }, Lcn/jzvd/Jzvd;-><init>(Landroid/content/Context;)V
  .line 59
    new-instance p1, Lcn/jzvd/JzvdStd$1;
    invoke-direct { p1, p0 }, Lcn/jzvd/JzvdStd$1;-><init>(Lcn/jzvd/JzvdStd;)V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->battertReceiver:Landroid/content/BroadcastReceiver;
  .line 90
    new-instance p1, Lcn/jzvd/JzvdStd$2;
    invoke-direct { p1, p0 }, Lcn/jzvd/JzvdStd$2;-><init>(Lcn/jzvd/JzvdStd;)V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->wifiReceiver:Landroid/content/BroadcastReceiver;
  .line 104
    new-instance p1, Ljava/util/ArrayDeque;
    invoke-direct { p1 }, Ljava/util/ArrayDeque;-><init>()V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->delayTask:Ljava/util/ArrayDeque;
  .line 271
    new-instance p1, Landroid/view/GestureDetector;
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcn/jzvd/JzvdStd$3;
    invoke-direct { v1, p0 }, Lcn/jzvd/JzvdStd$3;-><init>(Lcn/jzvd/JzvdStd;)V
    invoke-direct { p1, v0, v1 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->gestureDetector:Landroid/view/GestureDetector;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 4
  .line 111
    invoke-direct { p0, p1, p2 }, Lcn/jzvd/Jzvd;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 59
    new-instance p1, Lcn/jzvd/JzvdStd$1;
    invoke-direct { p1, p0 }, Lcn/jzvd/JzvdStd$1;-><init>(Lcn/jzvd/JzvdStd;)V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->battertReceiver:Landroid/content/BroadcastReceiver;
  .line 90
    new-instance p1, Lcn/jzvd/JzvdStd$2;
    invoke-direct { p1, p0 }, Lcn/jzvd/JzvdStd$2;-><init>(Lcn/jzvd/JzvdStd;)V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->wifiReceiver:Landroid/content/BroadcastReceiver;
  .line 104
    new-instance p1, Ljava/util/ArrayDeque;
    invoke-direct { p1 }, Ljava/util/ArrayDeque;-><init>()V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->delayTask:Ljava/util/ArrayDeque;
  .line 271
    new-instance p1, Landroid/view/GestureDetector;
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p2
    new-instance v0, Lcn/jzvd/JzvdStd$3;
    invoke-direct { v0, p0 }, Lcn/jzvd/JzvdStd$3;-><init>(Lcn/jzvd/JzvdStd;)V
    invoke-direct { p1, p2, v0 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->gestureDetector:Landroid/view/GestureDetector;
    return-void
.end method

.method public cancelDismissControlViewTimer()V
  .registers 2
  .line 916
    sget-object v0, Lcn/jzvd/JzvdStd;->DISMISS_CONTROL_VIEW_TIMER:Ljava/util/Timer;
    if-eqz v0, :L0
  .line 917
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
  :L0
  .line 919
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mDismissControlViewTimerTask:Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;
    if-eqz v0, :L1
  .line 920
    invoke-virtual { v0 }, Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;->cancel()Z
  :L1
    return-void
.end method

.method public changeStartButtonSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "size"
    }
  .end annotation
  .registers 3
  .line 200
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 201
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 202
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 203
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->loadingProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0 }, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 204
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 205
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    return-void
.end method

.method public changeUIToPreparingChangeUrl()V
  .registers 11
  .line 668
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 4
    const/4 v4, 4
    const/4 v5, 4
    const/4 v6, 0
    const/4 v7, 0
    move-object v2, p0
  .line 671
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 673
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUIToPreparingPlaying()V
  .registers 11
  .line 655
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 4
    const/4 v6, 0
    const/4 v7, 4
    move-object v2, p0
  .line 658
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 660
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUiToComplete()V
  .registers 11
  .line 734
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 0
    const/4 v4, 4
    const/4 v5, 0
    const/4 v6, 4
    const/4 v7, 0
    move-object v2, p0
  .line 737
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 739
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUiToError()V
  .registers 9
  .line 748
    iget v1, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v1, :L1
    const/4 v2, 1
    if-eq v1, v2, :L0
    return-void
  :L0
    const/4 v6, 4
    const/4 v7, 0
    const/4 v1, 0
    const/4 v2, 4
    const/4 v3, 0
    const/4 v4, 4
    const/4 v5, 4
    move-object v0, p0
  .line 755
    invoke-virtual/range { v0 .. v7 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 757
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
  :L1
    const/4 v6, 4
    const/4 v7, 0
    const/4 v1, 4
    const/4 v2, 4
    const/4 v3, 0
    const/4 v4, 4
    const/4 v5, 4
    move-object v0, p0
  .line 750
    invoke-virtual/range { v0 .. v7 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 752
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUiToNormal()V
  .registers 11
  .line 629
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 0
    const/4 v4, 4
    const/4 v5, 0
    const/4 v6, 4
    const/4 v7, 0
    move-object v2, p0
  .line 632
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 634
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUiToPauseClear()V
  .registers 11
  .line 721
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 0
    const/4 v9, 4
    const/4 v3, 4
    const/4 v4, 4
    const/4 v5, 4
    const/4 v6, 4
    const/4 v7, 4
    move-object v2, p0
  .line 724
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
    return-void
.end method

.method public changeUiToPauseShow()V
  .registers 11
  .line 708
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 4
    const/4 v7, 4
    move-object v2, p0
  .line 711
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 713
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUiToPlayingClear()V
  .registers 11
  .line 695
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 0
    const/4 v9, 4
    const/4 v3, 4
    const/4 v4, 4
    const/4 v5, 4
    const/4 v6, 4
    const/4 v7, 4
    move-object v2, p0
  .line 698
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
    return-void
.end method

.method public changeUiToPlayingShow()V
  .registers 11
  .line 681
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 4
    const/4 v7, 4
    move-object v2, p0
  .line 684
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 686
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUiToPreparing()V
  .registers 11
  .line 642
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    if-eqz v0, :L0
    const/4 v1, 1
    if-eq v0, v1, :L0
    return-void
  :L0
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 4
    const/4 v4, 4
    const/4 v5, 4
    const/4 v6, 0
    const/4 v7, 0
    move-object v2, p0
  .line 645
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 647
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
    return-void
.end method

.method public changeUrl(Lcn/jzvd/JZDataSource;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "jzDataSource",
      "seekToInAdvance"
    }
  .end annotation
  .registers 4
  .line 195
    invoke-super { p0, p1, p2, p3 }, Lcn/jzvd/Jzvd;->changeUrl(Lcn/jzvd/JZDataSource;J)V
  .line 196
    iget-object p2, p0, Lcn/jzvd/JzvdStd;->titleTextView:Landroid/widget/TextView;
    iget-object p1, p1, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected clickBack()V
  .registers 1
  .line 418
    invoke-static { }, Lcn/jzvd/JzvdStd;->backPress()Z
    return-void
.end method

.method protected clickBackTiny()V
  .registers 1
  .line 414
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clearFloatScreen()V
    return-void
.end method

.method protected clickClarity()V
  .registers 9
  .line 364
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->onCLickUiToggleToClear()V
  .line 366
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    const-string v1, "layout_inflater"
  .line 367
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/LayoutInflater;
  .line 368
    sget v1, Lcn/jzvd/R$layout;->jz_layout_clarity:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
  .line 370
    new-instance v1, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0, v0 }, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda1;-><init>(Lcn/jzvd/JzvdStd;Landroid/widget/LinearLayout;)V
    const/4 v3, 0
    move v4, v3
  :L0
  .line 392
    iget-object v5, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-object v5, v5, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v5 }, Ljava/util/LinkedHashMap;->size()I
    move-result v5
    if-ge v4, v5, :L2
  .line 393
    iget-object v5, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v5, v4 }, Lcn/jzvd/JZDataSource;->getKeyFromDataSource(I)Ljava/lang/String;
    move-result-object v5
  .line 394
    iget-object v6, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    sget v7, Lcn/jzvd/R$layout;->jz_layout_clarity_item:I
    invoke-static { v6, v7, v2 }, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v6
    check-cast v6, Landroid/widget/TextView;
  .line 395
    invoke-virtual { v6, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 396
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v6, v5 }, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V
  .line 397
    invoke-virtual { v0, v6, v4 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
  .line 398
    invoke-virtual { v6, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 399
    iget-object v5, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget v5, v5, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    if-ne v4, v5, :L1
  .line 400
    const-string v5, "#fff85959"
    invoke-static { v5 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v5
    invoke-virtual { v6, v5 }, Landroid/widget/TextView;->setTextColor(I)V
  :L1
    add-int/lit8 v4, v4, 1
    goto :L0
  :L2
  .line 404
    new-instance v1, Landroid/widget/PopupWindow;
    iget-object v2, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    const/high16 v4, 17264
    invoke-static { v2, v4 }, Lcn/jzvd/JZUtils;->dip2px(Landroid/content/Context;F)I
    move-result v2
    const/4 v4, -1
    const/4 v5, 1
    invoke-direct { v1, v0, v2, v4, v5 }, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V
    iput-object v1, p0, Lcn/jzvd/JzvdStd;->clarityPopWindow:Landroid/widget/PopupWindow;
  .line 405
    invoke-virtual { v1, v0 }, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V
  .line 406
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarityPopWindow:Landroid/widget/PopupWindow;
    sget v1, Lcn/jzvd/R$style;->pop_animation:I
    invoke-virtual { v0, v1 }, Landroid/widget/PopupWindow;->setAnimationStyle(I)V
  .line 407
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarityPopWindow:Landroid/widget/PopupWindow;
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->textureViewContainer:Landroid/view/ViewGroup;
    const v2, 8388613
    invoke-virtual { v0, v1, v2, v3, v3 }, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V
    return-void
.end method

.method protected clickPoster()V
  .registers 4
  .line 426
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    if-eqz v0, :L4
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-object v0, v0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 430
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    if-nez v0, :L2
  .line 431
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "file"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 432
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
  .line 433
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->isWifiConnected(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L1
    sget-boolean v0, Lcn/jzvd/JzvdStd;->WIFI_TIP_DIALOG_SHOWED:Z
    if-nez v0, :L1
  .line 434
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->showWifiDialog()V
    return-void
  :L1
  .line 437
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startVideo()V
    return-void
  :L2
  .line 438
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 7
    if-ne v0, v1, :L3
  .line 439
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->onClickUiToggle()V
  :L3
    return-void
  :L4
  .line 427
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcn/jzvd/R$string;->no_url:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    return-void
.end method

.method protected clickRetryBtn()V
  .registers 4
  .line 349
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-object v0, v0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 353
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "file"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
  .line 354
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentUrl()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
  .line 355
    invoke-static { v0 }, Lcn/jzvd/JZUtils;->isWifiConnected(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :L1
    sget-boolean v0, Lcn/jzvd/JzvdStd;->WIFI_TIP_DIALOG_SHOWED:Z
    if-nez v0, :L1
  .line 356
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->showWifiDialog()V
    return-void
  :L1
  .line 359
    iget-wide v0, p0, Lcn/jzvd/JzvdStd;->mCurrentPosition:J
    iput-wide v0, p0, Lcn/jzvd/JzvdStd;->seekToInAdvance:J
  .line 360
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startVideo()V
    return-void
  :L2
  .line 350
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcn/jzvd/R$string;->no_url:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
    return-void
.end method

.method protected clickSurfaceContainer()V
  .registers 1
  .line 422
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startDismissControlViewTimer()V
    return-void
.end method

.method public createDialogWithView(Landroid/view/View;)Landroid/app/Dialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "localView"
    }
  .end annotation
  .registers 5
  .line 895
    new-instance v0, Landroid/app/Dialog;
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    sget v2, Lcn/jzvd/R$style;->jz_style_dialog_progress:I
    invoke-direct { v0, v1, v2 }, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V
  .line 896
    invoke-virtual { v0, p1 }, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V
  .line 897
    invoke-virtual { v0 }, Landroid/app/Dialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    const/16 v1, 8
  .line 898
    invoke-virtual { p1, v1 }, Landroid/view/Window;->addFlags(I)V
    const/16 v1, 32
  .line 899
    invoke-virtual { p1, v1 }, Landroid/view/Window;->addFlags(I)V
    const/16 v1, 16
  .line 900
    invoke-virtual { p1, v1 }, Landroid/view/Window;->addFlags(I)V
    const/4 v1, -2
  .line 901
    invoke-virtual { p1, v1, v1 }, Landroid/view/Window;->setLayout(II)V
  .line 902
    invoke-virtual { p1 }, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;
    move-result-object v1
    const/16 v2, 17
  .line 903
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I
  .line 904
    invoke-virtual { p1, v1 }, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    return-object v0
.end method

.method public dismissBrightnessDialog()V
  .registers 2
  .line 888
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->dismissBrightnessDialog()V
  .line 889
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mBrightnessDialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 890
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  :L0
    return-void
.end method

.method public dismissProgressDialog()V
  .registers 2
  .line 822
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->dismissProgressDialog()V
  .line 823
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mProgressDialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 824
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  :L0
    return-void
.end method

.method public dismissVolumeDialog()V
  .registers 2
  .line 858
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->dismissVolumeDialog()V
  .line 859
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mVolumeDialog:Landroid/app/Dialog;
    if-eqz v0, :L0
  .line 860
    invoke-virtual { v0 }, Landroid/app/Dialog;->dismiss()V
  :L0
    return-void
.end method

.method public dissmissControlView()V
  .registers 3
  .line 939
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    if-eqz v0, :L0
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/16 v1, 8
    if-eq v0, v1, :L0
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 7
    if-eq v0, v1, :L0
  .line 942
    new-instance v0, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda0;-><init>(Lcn/jzvd/JzvdStd;)V
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method

.method public getLayoutId()I
  .registers 2
  .line 210
    sget v0, Lcn/jzvd/R$layout;->jz_layout_std:I
    return v0
.end method

.method public init(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 116
    invoke-super { p0, p1 }, Lcn/jzvd/Jzvd;->init(Landroid/content/Context;)V
  .line 117
    sget v0, Lcn/jzvd/R$id;->battery_time_layout:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->batteryTimeLayout:Landroid/widget/LinearLayout;
  .line 118
    sget v0, Lcn/jzvd/R$id;->bottom_progress:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ProgressBar;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
  .line 119
    sget v0, Lcn/jzvd/R$id;->title:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->titleTextView:Landroid/widget/TextView;
  .line 120
    sget v0, Lcn/jzvd/R$id;->back:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->backButton:Landroid/widget/ImageView;
  .line 121
    sget v0, Lcn/jzvd/R$id;->poster:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->posterImageView:Landroid/widget/ImageView;
  .line 122
    sget v0, Lcn/jzvd/R$id;->loading:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ProgressBar;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->loadingProgressBar:Landroid/widget/ProgressBar;
  .line 123
    sget v0, Lcn/jzvd/R$id;->back_tiny:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
  .line 124
    sget v0, Lcn/jzvd/R$id;->battery_level:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
  .line 125
    sget v0, Lcn/jzvd/R$id;->video_current_time:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->videoCurrentTime:Landroid/widget/TextView;
  .line 126
    sget v0, Lcn/jzvd/R$id;->replay_text:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
  .line 127
    sget v0, Lcn/jzvd/R$id;->clarity:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
  .line 128
    sget v0, Lcn/jzvd/R$id;->retry_btn:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mRetryBtn:Landroid/widget/TextView;
  .line 129
    sget v0, Lcn/jzvd/R$id;->retry_layout:I
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mRetryLayout:Landroid/widget/LinearLayout;
  .line 131
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryTimeLayout:Landroid/widget/LinearLayout;
    if-nez v0, :L0
  .line 132
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->batteryTimeLayout:Landroid/widget/LinearLayout;
  :L0
  .line 134
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    if-nez v0, :L1
  .line 135
    new-instance v0, Landroid/widget/ProgressBar;
    invoke-direct { v0, p1 }, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
  :L1
  .line 137
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->titleTextView:Landroid/widget/TextView;
    if-nez v0, :L2
  .line 138
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->titleTextView:Landroid/widget/TextView;
  :L2
  .line 140
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->backButton:Landroid/widget/ImageView;
    if-nez v0, :L3
  .line 141
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->backButton:Landroid/widget/ImageView;
  :L3
  .line 143
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->posterImageView:Landroid/widget/ImageView;
    if-nez v0, :L4
  .line 144
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->posterImageView:Landroid/widget/ImageView;
  :L4
  .line 146
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->loadingProgressBar:Landroid/widget/ProgressBar;
    if-nez v0, :L5
  .line 147
    new-instance v0, Landroid/widget/ProgressBar;
    invoke-direct { v0, p1 }, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->loadingProgressBar:Landroid/widget/ProgressBar;
  :L5
  .line 149
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
    if-nez v0, :L6
  .line 150
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
  :L6
  .line 152
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    if-nez v0, :L7
  .line 153
    new-instance v0, Landroid/widget/ImageView;
    invoke-direct { v0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
  :L7
  .line 155
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->videoCurrentTime:Landroid/widget/TextView;
    if-nez v0, :L8
  .line 156
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->videoCurrentTime:Landroid/widget/TextView;
  :L8
  .line 158
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
    if-nez v0, :L9
  .line 159
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
  :L9
  .line 161
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    if-nez v0, :L10
  .line 162
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
  :L10
  .line 164
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mRetryBtn:Landroid/widget/TextView;
    if-nez v0, :L11
  .line 165
    new-instance v0, Landroid/widget/TextView;
    invoke-direct { v0, p1 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mRetryBtn:Landroid/widget/TextView;
  :L11
  .line 167
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mRetryLayout:Landroid/widget/LinearLayout;
    if-nez v0, :L12
  .line 168
    new-instance v0, Landroid/widget/LinearLayout;
    invoke-direct { v0, p1 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mRetryLayout:Landroid/widget/LinearLayout;
  :L12
  .line 171
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->posterImageView:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 172
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->backButton:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 173
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 174
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 175
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mRetryBtn:Landroid/widget/TextView;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method synthetic lambda$clickClarity$0$cn\u002djzvd\u002dJzvdStd(Landroid/widget/LinearLayout;Landroid/view/View;)V
  .registers 5
  .line 371
    invoke-virtual { p2 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
  .line 374
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iput p2, v0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
  .line 377
    iget-object p2, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getCurrentPositionWhenPlaying()J
    move-result-wide v0
    invoke-virtual { p0, p2, v0, v1 }, Lcn/jzvd/JzvdStd;->changeUrl(Lcn/jzvd/JZDataSource;J)V
  .line 379
    iget-object p2, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v0 }, Lcn/jzvd/JZDataSource;->getCurrentKey()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 p2, 0
  :L0
  .line 380
    invoke-virtual { p1 }, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    if-ge p2, v0, :L3
  .line 381
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget v0, v0, Lcn/jzvd/JZDataSource;->currentUrlIndex:I
    if-ne p2, v0, :L1
  .line 382
    invoke-virtual { p1, p2 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    const-string v1, "#fff85959"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L2
  :L1
  .line 384
    invoke-virtual { p1, p2 }, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    const-string v1, "#ffffff"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L2
    add-int/lit8 p2, p2, 1
    goto :L0
  :L3
  .line 387
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->clarityPopWindow:Landroid/widget/PopupWindow;
    if-eqz p1, :L4
  .line 388
    invoke-virtual { p1 }, Landroid/widget/PopupWindow;->dismiss()V
  :L4
    return-void
.end method

.method synthetic lambda$dissmissControlView$3$cn\u002djzvd\u002dJzvdStd()V
  .registers 3
  .line 943
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 944
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->topContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 945
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 947
    iget v0, p0, Lcn/jzvd/JzvdStd;->screen:I
    const/4 v1, 2
    if-eq v0, v1, :L0
  .line 948
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  :L0
    return-void
.end method

.method synthetic lambda$showWifiDialog$1$cn\u002djzvd\u002dJzvdStd(Landroid/content/DialogInterface;I)V
  .registers 3
  .line 488
    invoke-interface { p1 }, Landroid/content/DialogInterface;->dismiss()V
    const/4 p1, 1
  .line 489
    sput-boolean p1, Lcn/jzvd/JzvdStd;->WIFI_TIP_DIALOG_SHOWED:Z
  .line 490
    iget p1, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 p2, 6
    if-ne p1, p2, :L0
  .line 491
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->performClick()Z
    return-void
  :L0
  .line 493
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startVideo()V
    return-void
.end method

.method synthetic lambda$showWifiDialog$2$cn\u002djzvd\u002dJzvdStd(Landroid/content/DialogInterface;I)V
  .registers 3
  .line 498
    invoke-interface { p1 }, Landroid/content/DialogInterface;->dismiss()V
  .line 499
    invoke-static { }, Lcn/jzvd/JzvdStd;->releaseAllVideos()V
  .line 500
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clearFloatScreen()V
    return-void
.end method

.method public onCLickUiToggleToClear()V
  .registers 3
  .line 586
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 587
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L3
  .line 588
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPreparing()V
    return-void
  :L0
  .line 591
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 5
    if-ne v0, v1, :L1
  .line 592
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L3
  .line 593
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPlayingClear()V
    return-void
  :L1
  .line 596
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 6
    if-ne v0, v1, :L2
  .line 597
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L3
  .line 598
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPauseClear()V
    return-void
  :L2
  .line 601
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 7
    if-ne v0, v1, :L3
  .line 602
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L3
  .line 603
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToComplete()V
  :L3
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 328
    invoke-super { p0, p1 }, Lcn/jzvd/Jzvd;->onClick(Landroid/view/View;)V
  .line 329
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result p1
  .line 330
    sget v0, Lcn/jzvd/R$id;->poster:I
    if-ne p1, v0, :L0
  .line 331
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clickPoster()V
    return-void
  :L0
  .line 332
    sget v0, Lcn/jzvd/R$id;->surface_container:I
    if-ne p1, v0, :L1
  .line 333
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clickSurfaceContainer()V
  .line 334
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->clarityPopWindow:Landroid/widget/PopupWindow;
    if-eqz p1, :L5
  .line 335
    invoke-virtual { p1 }, Landroid/widget/PopupWindow;->dismiss()V
    return-void
  :L1
  .line 337
    sget v0, Lcn/jzvd/R$id;->back:I
    if-ne p1, v0, :L2
  .line 338
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clickBack()V
    return-void
  :L2
  .line 339
    sget v0, Lcn/jzvd/R$id;->back_tiny:I
    if-ne p1, v0, :L3
  .line 340
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clickBackTiny()V
    return-void
  :L3
  .line 341
    sget v0, Lcn/jzvd/R$id;->clarity:I
    if-ne p1, v0, :L4
  .line 342
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clickClarity()V
    return-void
  :L4
  .line 343
    sget v0, Lcn/jzvd/R$id;->retry_btn:I
    if-ne p1, v0, :L5
  .line 344
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->clickRetryBtn()V
  :L5
    return-void
.end method

.method public onClickUiToggle()V
  .registers 3
  .line 527
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-eqz v0, :L0
  .line 528
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->setSystemTimeAndBattery()V
  .line 529
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v1 }, Lcn/jzvd/JZDataSource;->getCurrentKey()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 531
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 1
    if-ne v0, v1, :L2
  .line 532
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPreparing()V
  .line 533
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L1
    goto :L6
  :L1
  .line 535
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->setSystemTimeAndBattery()V
    return-void
  :L2
  .line 537
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 5
    if-ne v0, v1, :L4
  .line 538
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L3
  .line 539
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPlayingClear()V
    return-void
  :L3
  .line 541
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPlayingShow()V
    return-void
  :L4
  .line 543
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 6
    if-ne v0, v1, :L6
  .line 544
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result v0
    if-nez v0, :L5
  .line 545
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPauseClear()V
    return-void
  :L5
  .line 547
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPauseShow()V
  :L6
    return-void
.end method

.method public onCompletion()V
  .registers 1
  .line 927
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onCompletion()V
  .line 928
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
    return-void
.end method

.method public onProgress(IJJ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "progress",
      "position",
      "duration"
    }
  .end annotation
  .registers 6
  .line 611
    invoke-super/range { p0 .. p5 }, Lcn/jzvd/Jzvd;->onProgress(IJJ)V
    move p2, p1
    move-object p1, p0
  .line 612
    iget-object p3, p1, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { p3, p2 }, Landroid/widget/ProgressBar;->setProgress(I)V
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "seekBar"
    }
  .end annotation
  .registers 2
  .line 516
    invoke-super { p0, p1 }, Lcn/jzvd/Jzvd;->onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .line 517
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
    return-void
.end method

.method public onStateAutoComplete()V
  .registers 3
  .line 256
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStateAutoComplete()V
  .line 257
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToComplete()V
  .line 258
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
  .line 259
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    const/16 v1, 100
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setProgress(I)V
    return-void
.end method

.method public onStateError()V
  .registers 1
  .line 250
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStateError()V
  .line 251
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToError()V
    return-void
.end method

.method public onStateNormal()V
  .registers 1
  .line 215
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStateNormal()V
  .line 216
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToNormal()V
    return-void
.end method

.method public onStatePause()V
  .registers 1
  .line 243
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStatePause()V
  .line 244
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPauseShow()V
  .line 245
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
    return-void
.end method

.method public onStatePlaying()V
  .registers 1
  .line 237
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStatePlaying()V
  .line 238
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPlayingClear()V
    return-void
.end method

.method public onStatePreparing()V
  .registers 1
  .line 221
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStatePreparing()V
  .line 222
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPreparing()V
    return-void
.end method

.method public onStatePreparingChangeUrl()V
  .registers 1
  .line 231
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStatePreparingChangeUrl()V
  .line 232
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUIToPreparingChangeUrl()V
    return-void
.end method

.method public onStatePreparingPlaying()V
  .registers 1
  .line 226
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->onStatePreparingPlaying()V
  .line 227
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->changeUIToPreparingPlaying()V
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "seekBar"
    }
  .end annotation
  .registers 2
  .line 522
    invoke-super { p0, p1 }, Lcn/jzvd/Jzvd;->onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .line 523
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startDismissControlViewTimer()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 9
  .line 297
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result v0
  .line 298
    sget v1, Lcn/jzvd/R$id;->surface_container:I
    const/4 v2, 1
    if-ne v0, v1, :L3
  .line 299
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-eq v0, v2, :L0
    goto :L2
  :L0
  .line 304
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startDismissControlViewTimer()V
  .line 305
    iget-boolean v0, p0, Lcn/jzvd/JzvdStd;->mChangePosition:Z
    if-eqz v0, :L2
  .line 306
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getDuration()J
    move-result-wide v0
  .line 307
    iget-wide v2, p0, Lcn/jzvd/JzvdStd;->mSeekTimePosition:J
    const-wide/16 v4, 100
    mul-long/2addr v2, v4
    const-wide/16 v4, 0
    cmp-long v4, v0, v4
    if-nez v4, :L1
    const-wide/16 v0, 1
  :L1
    div-long/2addr v2, v0
    long-to-int v0, v2
  .line 308
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v1, v0 }, Landroid/widget/ProgressBar;->setProgress(I)V
  :L2
  .line 312
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->gestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { v0, p2 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    goto :L6
  :L3
  .line 313
    sget v1, Lcn/jzvd/R$id;->bottom_seek_progress:I
    if-ne v0, v1, :L6
  .line 314
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-eqz v0, :L5
    if-eq v0, v2, :L4
    goto :L6
  :L4
  .line 319
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->startDismissControlViewTimer()V
    goto :L6
  :L5
  .line 316
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
  :L6
  .line 323
    invoke-super { p0, p1, p2 }, Lcn/jzvd/Jzvd;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public registerWifiListener(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
    if-nez p1, :L0
    return-void
  :L0
  .line 956
    invoke-static { p1 }, Lcn/jzvd/JZUtils;->isWifiConnected(Landroid/content/Context;)Z
    move-result v0
    iput-boolean v0, p0, Lcn/jzvd/JzvdStd;->mIsWifi:Z
  .line 957
    new-instance v0, Landroid/content/IntentFilter;
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-direct { v0, v1 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
  .line 958
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->wifiReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    return-void
.end method

.method public reset()V
  .registers 2
  .line 933
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->reset()V
  .line 934
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
  .line 935
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->unregisterWifiListener(Landroid/content/Context;)V
    return-void
.end method

.method public resetProgressAndTime()V
  .registers 3
  .line 623
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->resetProgressAndTime()V
  .line 624
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setProgress(I)V
  .line 625
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V
    return-void
.end method

.method public setAllControlsVisiblity(IIIIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "topCon",
      "bottomCon",
      "startBtn",
      "loadingPro",
      "posterImg",
      "bottomPro",
      "retryLayout"
    }
  .end annotation
  .registers 9
  .line 767
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->topContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 768
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { p1, p2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 769
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { p1, p3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 770
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->loadingProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { p1, p4 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 771
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->posterImageView:Landroid/widget/ImageView;
    invoke-virtual { p1, p5 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 772
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { p1, p6 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 773
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mRetryLayout:Landroid/widget/LinearLayout;
    invoke-virtual { p1, p7 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
.end method

.method public setBatteryLevel()V
  .registers 4
  .line 568
    sget v0, Lcn/jzvd/JzvdStd;->LAST_GET_BATTERYLEVEL_PERCENT:I
    const/16 v1, 15
    if-ge v0, v1, :L0
  .line 570
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_battery_level_10:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    return-void
  :L0
    const/16 v2, 40
    if-lt v0, v1, :L1
    if-ge v0, v2, :L1
  .line 572
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_battery_level_30:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    return-void
  :L1
    const/16 v1, 60
    if-lt v0, v2, :L2
    if-ge v0, v1, :L2
  .line 574
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_battery_level_50:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    return-void
  :L2
    const/16 v2, 80
    if-lt v0, v1, :L3
    if-ge v0, v2, :L3
  .line 576
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_battery_level_70:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    return-void
  :L3
    const/16 v1, 95
    if-lt v0, v2, :L4
    if-ge v0, v1, :L4
  .line 578
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_battery_level_90:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    return-void
  :L4
    if-lt v0, v1, :L5
    const/16 v1, 100
    if-gt v0, v1, :L5
  .line 580
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryLevel:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_battery_level_100:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  :L5
    return-void
.end method

.method public setBufferProgress(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bufferProgress"
    }
  .end annotation
  .registers 3
  .line 617
    invoke-super { p0, p1 }, Lcn/jzvd/Jzvd;->setBufferProgress(I)V
  .line 618
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, p1 }, Landroid/widget/ProgressBar;->setSecondaryProgress(I)V
    return-void
.end method

.method public setScreenFullscreen()V
  .registers 4
  .line 456
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->setScreenFullscreen()V
  .line 458
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->fullscreenButton:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_shrink:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 459
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->backButton:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 460
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 461
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryTimeLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 462
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    iget-object v0, v0, Lcn/jzvd/JZDataSource;->urlsMap:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->size()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :L0
  .line 463
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L1
  :L0
  .line 465
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    iget-object v2, p0, Lcn/jzvd/JzvdStd;->jzDataSource:Lcn/jzvd/JZDataSource;
    invoke-virtual { v2 }, Lcn/jzvd/JZDataSource;->getCurrentKey()Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 466
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L1
  .line 468
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcn/jzvd/R$dimen;->jz_start_button_w_h_fullscreen:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->changeStartButtonSize(I)V
  .line 469
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->setSystemTimeAndBattery()V
    return-void
.end method

.method public setScreenNormal()V
  .registers 4
  .line 445
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->setScreenNormal()V
  .line 446
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->fullscreenButton:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_enlarge:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 447
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->backButton:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 448
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 449
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v2, Lcn/jzvd/R$dimen;->jz_start_button_w_h_normal:I
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->changeStartButtonSize(I)V
  .line 450
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->batteryTimeLayout:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 451
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
.end method

.method public setScreenTiny()V
  .registers 11
  .line 474
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->setScreenTiny()V
  .line 475
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->tinyBackImageView:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    const/4 v8, 4
    const/4 v9, 4
    const/4 v3, 4
    const/4 v4, 4
    const/4 v5, 4
    const/4 v6, 4
    const/4 v7, 4
    move-object v2, p0
  .line 476
    invoke-virtual/range { v2 .. v9 }, Lcn/jzvd/JzvdStd;->setAllControlsVisiblity(IIIIIII)V
  .line 478
    iget-object v0, v2, Lcn/jzvd/JzvdStd;->batteryTimeLayout:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 479
    iget-object v0, v2, Lcn/jzvd/JzvdStd;->clarity:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
.end method

.method public setSystemTimeAndBattery()V
  .registers 5
  .line 553
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string v1, "HH:mm"
    invoke-direct { v0, v1 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
  .line 554
    new-instance v1, Ljava/util/Date;
    invoke-direct { v1 }, Ljava/util/Date;-><init>()V
  .line 555
    iget-object v2, p0, Lcn/jzvd/JzvdStd;->videoCurrentTime:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 556
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sget-wide v2, Lcn/jzvd/JzvdStd;->LAST_GET_BATTERYLEVEL_TIME:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 30000
    cmp-long v0, v0, v2
    if-lez v0, :L0
  .line 557
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sput-wide v0, Lcn/jzvd/JzvdStd;->LAST_GET_BATTERYLEVEL_TIME:J
  .line 558
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->battertReceiver:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.BATTERY_CHANGED"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    return-void
  :L0
  .line 563
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->setBatteryLevel()V
    return-void
.end method

.method public setUp(Lcn/jzvd/JZDataSource;ILjava/lang/Class;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "jzDataSource",
      "screen",
      "mediaInterfaceClass"
    }
  .end annotation
  .registers 10
  .line 179
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcn/jzvd/JzvdStd;->gobakFullscreenTime:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 200
    cmp-long v0, v0, v2
    if-gez v0, :L0
    goto :L1
  :L0
  .line 183
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v4, p0, Lcn/jzvd/JzvdStd;->gotoFullscreenTime:J
    sub-long/2addr v0, v4
    cmp-long v0, v0, v2
    if-gez v0, :L2
  :L1
    return-void
  :L2
  .line 188
    invoke-super { p0, p1, p2, p3 }, Lcn/jzvd/Jzvd;->setUp(Lcn/jzvd/JZDataSource;ILjava/lang/Class;)V
  .line 189
    iget-object p3, p0, Lcn/jzvd/JzvdStd;->titleTextView:Landroid/widget/TextView;
    iget-object p1, p1, Lcn/jzvd/JZDataSource;->title:Ljava/lang/String;
    invoke-virtual { p3, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 190
    invoke-virtual { p0, p2 }, Lcn/jzvd/JzvdStd;->setScreen(I)V
    return-void
.end method

.method public showBrightnessDialog(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "brightnessPercent"
    }
  .end annotation
  .registers 5
  .line 866
    invoke-super { p0, p1 }, Lcn/jzvd/Jzvd;->showBrightnessDialog(I)V
  .line 867
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mBrightnessDialog:Landroid/app/Dialog;
    if-nez v0, :L0
  .line 868
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    sget v1, Lcn/jzvd/R$layout;->jz_dialog_brightness:I
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
  .line 869
    sget v1, Lcn/jzvd/R$id;->tv_brightness:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    iput-object v1, p0, Lcn/jzvd/JzvdStd;->mDialogBrightnessTextView:Landroid/widget/TextView;
  .line 870
    sget v1, Lcn/jzvd/R$id;->brightness_progressbar:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ProgressBar;
    iput-object v1, p0, Lcn/jzvd/JzvdStd;->mDialogBrightnessProgressBar:Landroid/widget/ProgressBar;
  .line 871
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->createDialogWithView(Landroid/view/View;)Landroid/app/Dialog;
    move-result-object v0
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mBrightnessDialog:Landroid/app/Dialog;
  :L0
  .line 873
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mBrightnessDialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->isShowing()Z
    move-result v0
    if-nez v0, :L1
  .line 874
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mBrightnessDialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->show()V
  :L1
    const/16 v0, 100
    if-le p1, v0, :L2
    move p1, v0
    goto :L3
  :L2
    if-gez p1, :L3
    const/4 p1, 0
  :L3
  .line 881
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mDialogBrightnessTextView:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "%"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 882
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->mDialogBrightnessProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, p1 }, Landroid/widget/ProgressBar;->setProgress(I)V
  .line 883
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->onCLickUiToggleToClear()V
    return-void
.end method

.method public showProgressDialog(FLjava/lang/String;JLjava/lang/String;J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "deltaX",
      "seekTime",
      "seekTimePosition",
      "totalTime",
      "totalTimeDuration"
    }
  .end annotation
  .registers 12
  .line 796
    invoke-super/range { p0 .. p7 }, Lcn/jzvd/Jzvd;->showProgressDialog(FLjava/lang/String;JLjava/lang/String;J)V
    move-wide v0, p6
    move-object p6, p5
    move-wide p4, p3
    move-object p3, p2
    move p2, p1
    move-object p1, p0
  .line 797
    iget-object p7, p1, Lcn/jzvd/JzvdStd;->mProgressDialog:Landroid/app/Dialog;
    if-nez p7, :L0
  .line 798
    iget-object p7, p1, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    invoke-static { p7 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p7
    sget v2, Lcn/jzvd/R$layout;->jz_dialog_progress:I
    const/4 v3, 0
    invoke-virtual { p7, v2, v3 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p7
  .line 799
    sget v2, Lcn/jzvd/R$id;->duration_progressbar:I
    invoke-virtual { p7, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ProgressBar;
    iput-object v2, p1, Lcn/jzvd/JzvdStd;->mDialogProgressBar:Landroid/widget/ProgressBar;
  .line 800
    sget v2, Lcn/jzvd/R$id;->tv_current:I
    invoke-virtual { p7, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    iput-object v2, p1, Lcn/jzvd/JzvdStd;->mDialogSeekTime:Landroid/widget/TextView;
  .line 801
    sget v2, Lcn/jzvd/R$id;->tv_duration:I
    invoke-virtual { p7, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/TextView;
    iput-object v2, p1, Lcn/jzvd/JzvdStd;->mDialogTotalTime:Landroid/widget/TextView;
  .line 802
    sget v2, Lcn/jzvd/R$id;->duration_image_tip:I
    invoke-virtual { p7, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    iput-object v2, p1, Lcn/jzvd/JzvdStd;->mDialogIcon:Landroid/widget/ImageView;
  .line 803
    invoke-virtual { p0, p7 }, Lcn/jzvd/JzvdStd;->createDialogWithView(Landroid/view/View;)Landroid/app/Dialog;
    move-result-object p7
    iput-object p7, p1, Lcn/jzvd/JzvdStd;->mProgressDialog:Landroid/app/Dialog;
  :L0
  .line 805
    iget-object p7, p1, Lcn/jzvd/JzvdStd;->mProgressDialog:Landroid/app/Dialog;
    invoke-virtual { p7 }, Landroid/app/Dialog;->isShowing()Z
    move-result p7
    if-nez p7, :L1
  .line 806
    iget-object p7, p1, Lcn/jzvd/JzvdStd;->mProgressDialog:Landroid/app/Dialog;
    invoke-virtual { p7 }, Landroid/app/Dialog;->show()V
  :L1
  .line 809
    iget-object p7, p1, Lcn/jzvd/JzvdStd;->mDialogSeekTime:Landroid/widget/TextView;
    invoke-virtual { p7, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 810
    iget-object p3, p1, Lcn/jzvd/JzvdStd;->mDialogTotalTime:Landroid/widget/TextView;
    new-instance p7, Ljava/lang/StringBuilder;
    const-string v2, " / "
    invoke-direct { p7, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p7, p6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p6
    invoke-virtual { p6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p6
    invoke-virtual { p3, p6 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 811
    iget-object p3, p1, Lcn/jzvd/JzvdStd;->mDialogProgressBar:Landroid/widget/ProgressBar;
    const-wide/16 p6, 0
    cmp-long p6, v0, p6
    if-gtz p6, :L2
    const/4 p4, 0
    goto :L3
  :L2
    const-wide/16 p6, 100
    mul-long/2addr p4, p6
    div-long/2addr p4, v0
    long-to-int p4, p4
  :L3
    invoke-virtual { p3, p4 }, Landroid/widget/ProgressBar;->setProgress(I)V
    const/4 p3, 0
    cmpl-float p2, p2, p3
    if-lez p2, :L4
  .line 813
    iget-object p2, p1, Lcn/jzvd/JzvdStd;->mDialogIcon:Landroid/widget/ImageView;
    sget p3, Lcn/jzvd/R$drawable;->jz_forward_icon:I
    invoke-virtual { p2, p3 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto :L5
  :L4
  .line 815
    iget-object p2, p1, Lcn/jzvd/JzvdStd;->mDialogIcon:Landroid/widget/ImageView;
    sget p3, Lcn/jzvd/R$drawable;->jz_backward_icon:I
    invoke-virtual { p2, p3 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  :L5
  .line 817
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->onCLickUiToggleToClear()V
    return-void
.end method

.method public showVolumeDialog(FI)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "deltaY",
      "volumePercent"
    }
  .end annotation
  .registers 5
  .line 830
    invoke-super { p0, p1, p2 }, Lcn/jzvd/Jzvd;->showVolumeDialog(FI)V
  .line 831
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mVolumeDialog:Landroid/app/Dialog;
    if-nez p1, :L0
  .line 832
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    sget v0, Lcn/jzvd/R$layout;->jz_dialog_volume:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p1
  .line 833
    sget v0, Lcn/jzvd/R$id;->volume_image_tip:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeImageView:Landroid/widget/ImageView;
  .line 834
    sget v0, Lcn/jzvd/R$id;->tv_volume:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeTextView:Landroid/widget/TextView;
  .line 835
    sget v0, Lcn/jzvd/R$id;->volume_progressbar:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ProgressBar;
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeProgressBar:Landroid/widget/ProgressBar;
  .line 836
    invoke-virtual { p0, p1 }, Lcn/jzvd/JzvdStd;->createDialogWithView(Landroid/view/View;)Landroid/app/Dialog;
    move-result-object p1
    iput-object p1, p0, Lcn/jzvd/JzvdStd;->mVolumeDialog:Landroid/app/Dialog;
  :L0
  .line 838
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mVolumeDialog:Landroid/app/Dialog;
    invoke-virtual { p1 }, Landroid/app/Dialog;->isShowing()Z
    move-result p1
    if-nez p1, :L1
  .line 839
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mVolumeDialog:Landroid/app/Dialog;
    invoke-virtual { p1 }, Landroid/app/Dialog;->show()V
  :L1
    if-gtz p2, :L2
  .line 842
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeImageView:Landroid/widget/ImageView;
    sget v0, Lcn/jzvd/R$drawable;->jz_close_volume:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto :L3
  :L2
  .line 844
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeImageView:Landroid/widget/ImageView;
    sget v0, Lcn/jzvd/R$drawable;->jz_add_volume:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  :L3
    const/16 p1, 100
    if-le p2, p1, :L4
    move p2, p1
    goto :L5
  :L4
    if-gez p2, :L5
    const/4 p2, 0
  :L5
  .line 851
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeTextView:Landroid/widget/TextView;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 852
    iget-object p1, p0, Lcn/jzvd/JzvdStd;->mDialogVolumeProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { p1, p2 }, Landroid/widget/ProgressBar;->setProgress(I)V
  .line 853
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->onCLickUiToggleToClear()V
    return-void
.end method

.method public showWifiDialog()V
  .registers 4
  .line 484
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->showWifiDialog()V
  .line 485
    new-instance v0, Landroid/app/AlertDialog$Builder;
    iget-object v1, p0, Lcn/jzvd/JzvdStd;->jzvdContext:Landroid/content/Context;
    invoke-direct { v0, v1 }, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
  .line 486
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcn/jzvd/R$string;->tips_not_wifi:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
  .line 487
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcn/jzvd/R$string;->tips_not_wifi_confirm:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda2;
    invoke-direct { v2, p0 }, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda2;-><init>(Lcn/jzvd/JzvdStd;)V
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 497
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcn/jzvd/R$string;->tips_not_wifi_cancel:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda3;
    invoke-direct { v2, p0 }, Lcn/jzvd/JzvdStd$$ExternalSyntheticLambda3;-><init>(Lcn/jzvd/JzvdStd;)V
    invoke-virtual { v0, v1, v2 }, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
  .line 502
    new-instance v1, Lcn/jzvd/JzvdStd$4;
    invoke-direct { v1, p0 }, Lcn/jzvd/JzvdStd$4;-><init>(Lcn/jzvd/JzvdStd;)V
    invoke-virtual { v0, v1 }, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;
  .line 511
    invoke-virtual { v0 }, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/AlertDialog;->show()V
    return-void
.end method

.method public startDismissControlViewTimer()V
  .registers 5
  .line 909
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->cancelDismissControlViewTimer()V
  .line 910
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    sput-object v0, Lcn/jzvd/JzvdStd;->DISMISS_CONTROL_VIEW_TIMER:Ljava/util/Timer;
  .line 911
    new-instance v0, Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;
    invoke-direct { v0, p0 }, Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;-><init>(Lcn/jzvd/JzvdStd;)V
    iput-object v0, p0, Lcn/jzvd/JzvdStd;->mDismissControlViewTimerTask:Lcn/jzvd/JzvdStd$DismissControlViewTimerTask;
  .line 912
    sget-object v1, Lcn/jzvd/JzvdStd;->DISMISS_CONTROL_VIEW_TIMER:Ljava/util/Timer;
    const-wide/16 v2, 2500
    invoke-virtual { v1, v0, v2, v3 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-void
.end method

.method public startVideo()V
  .registers 2
  .line 264
    invoke-super { p0 }, Lcn/jzvd/Jzvd;->startVideo()V
  .line 265
    invoke-virtual { p0 }, Lcn/jzvd/JzvdStd;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcn/jzvd/JzvdStd;->registerWifiListener(Landroid/content/Context;)V
    return-void
.end method

.method public unregisterWifiListener(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L2
  .registers 3
    if-nez p1, :L0
    goto :L3
  :L0
  .line 964
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->wifiReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { p1, v0 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 966
    invoke-virtual { p1 }, Ljava/lang/IllegalArgumentException;->printStackTrace()V
  :L3
    return-void
.end method

.method public updateStartImage()V
  .registers 5
  .line 777
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 5
    const/4 v2, 0
    const/16 v3, 8
    if-ne v0, v1, :L0
  .line 778
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 779
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_click_pause_selector:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 780
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
  :L0
  .line 781
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    if-ne v0, v3, :L1
  .line 782
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 783
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
  :L1
  .line 784
    iget v0, p0, Lcn/jzvd/JzvdStd;->state:I
    const/4 v1, 7
    if-ne v0, v1, :L2
  .line 785
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 786
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_click_replay_selector:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 787
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
  :L2
  .line 789
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->startButton:Landroid/widget/ImageView;
    sget v1, Lcn/jzvd/R$drawable;->jz_click_play_selector:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 790
    iget-object v0, p0, Lcn/jzvd/JzvdStd;->replayTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
.end method
