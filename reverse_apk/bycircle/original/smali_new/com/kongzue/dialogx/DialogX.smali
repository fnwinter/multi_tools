.class public Lcom/kongzue/dialogx/DialogX;
.super Ljava/lang/Object;
.source "DialogX.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/DialogX$IMPL_MODE;,
    Lcom/kongzue/dialogx/DialogX$THEME;
  }
.end annotation

.field public static DEBUGMODE:Z = true

.field public final static ERROR_INIT_TIPS:Ljava/lang/String; = "DialogX.init: \u521d\u59cb\u5316\u5f02\u5e38\uff0ccontext \u4e3a null \u6216\u672a\u521d\u59cb\u5316\uff0c\u8be6\u60c5\u8bf7\u67e5\u770b https://github.com/kongzue/DialogX/wiki"

.field public static autoRunOnUIThread:Z

.field public static autoShowInputKeyboard:Z

.field public static backgroundColor:I

.field public static bottomDialogNavbarColor:I

.field public static buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static cancelButtonText:Ljava/lang/String;

.field public static cancelable:Z

.field public static cancelableTipDialog:Z

.field public static dialogLifeCycleListener:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
      ">;"
    }
  .end annotation
.end field

.field public static dialogMaxWidth:I

.field public static enterAnimDuration:J

.field public static exitAnimDuration:J

.field public static globalHoverWindow:Z

.field public static globalStyle:Lcom/kongzue/dialogx/interfaces/DialogXStyle;

.field public static globalTheme:Lcom/kongzue/dialogx/DialogX$THEME;

.field public static implIMPLMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;

.field public static inputInfo:Lcom/kongzue/dialogx/util/InputInfo;

.field public static menuTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static menuTitleInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static okButtonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static onlyOnePopNotification:Z

.field public static onlyOnePopTip:Z

.field public static popTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static tipBackgroundColor:I

.field public static tipProgressColor:I

.field public static tipTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static tipTheme:Lcom/kongzue/dialogx/DialogX$THEME;

.field public static titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field public static touchSlideTriggerThreshold:I

.field public static useActivityLayoutTranslationNavigationBar:Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public static useHaptic:Z

.method static constructor <clinit>()V
  .registers 4
  .line 31
    invoke-static { }, Lcom/kongzue/dialogx/style/MaterialStyle;->style()Lcom/kongzue/dialogx/style/MaterialStyle;
    move-result-object v0
    sput-object v0, Lcom/kongzue/dialogx/DialogX;->globalStyle:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
  .line 34
    sget-object v0, Lcom/kongzue/dialogx/DialogX$THEME;->LIGHT:Lcom/kongzue/dialogx/DialogX$THEME;
    sput-object v0, Lcom/kongzue/dialogx/DialogX;->globalTheme:Lcom/kongzue/dialogx/DialogX$THEME;
  .line 40
    sget-object v0, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    sput-object v0, Lcom/kongzue/dialogx/DialogX;->implIMPLMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    const/4 v0, 1
  .line 46
    sput-boolean v0, Lcom/kongzue/dialogx/DialogX;->autoShowInputKeyboard:Z
    const/4 v1, 0
  .line 49
    sput-boolean v1, Lcom/kongzue/dialogx/DialogX;->onlyOnePopTip:Z
  .line 52
    sput-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopNotification:Z
    const/4 v2, -1
  .line 79
    sput v2, Lcom/kongzue/dialogx/DialogX;->backgroundColor:I
  .line 82
    sput v2, Lcom/kongzue/dialogx/DialogX;->tipBackgroundColor:I
  .line 89
    sput v2, Lcom/kongzue/dialogx/DialogX;->tipProgressColor:I
  .line 92
    sput-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
  .line 95
    sput-boolean v1, Lcom/kongzue/dialogx/DialogX;->cancelableTipDialog:Z
    const-wide/16 v2, -1
  .line 104
    sput-wide v2, Lcom/kongzue/dialogx/DialogX;->enterAnimDuration:J
  .line 107
    sput-wide v2, Lcom/kongzue/dialogx/DialogX;->exitAnimDuration:J
  .line 113
    sput-boolean v0, Lcom/kongzue/dialogx/DialogX;->autoRunOnUIThread:Z
  .line 116
    sput-boolean v0, Lcom/kongzue/dialogx/DialogX;->useHaptic:Z
  .line 124
    sput-boolean v1, Lcom/kongzue/dialogx/DialogX;->useActivityLayoutTranslationNavigationBar:Z
  .line 130
    sput v1, Lcom/kongzue/dialogx/DialogX;->bottomDialogNavbarColor:I
    const/high16 v0, 16908
  .line 133
    invoke-static { v0 }, Lcom/kongzue/dialogx/DialogX;->dip2px(F)I
    move-result v0
    sput v0, Lcom/kongzue/dialogx/DialogX;->touchSlideTriggerThreshold:I
  .line 136
    sput-boolean v1, Lcom/kongzue/dialogx/DialogX;->globalHoverWindow:Z
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static dip2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dpValue"
    }
  .end annotation
  .registers 2
  .line 159
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p0, v0
    const/high16 v0, 16128
    add-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method

.method public static error(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 2
  .line 155
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->DEBUGMODE:Z
    if-eqz v0, :L0
    const-string v0, ">>>"
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static init(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 1
    if-nez p0, :L0
  .line 148
    const-string p0, "DialogX.init: \u521d\u59cb\u5316\u5f02\u5e38\uff0ccontext \u4e3a null \u6216\u672a\u521d\u59cb\u5316\uff0c\u8be6\u60c5\u8bf7\u67e5\u770b https://github.com/kongzue/DialogX/wiki"
    invoke-static { p0 }, Lcom/kongzue/dialogx/DialogX;->error(Ljava/lang/Object;)V
    return-void
  :L0
  .line 151
    invoke-static { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->init(Landroid/content/Context;)V
    return-void
.end method

.method public static varargs showDialogList([Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/DialogListBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogs"
    }
  .end annotation
  .registers 1
  .line 164
    invoke-static { p0 }, Lcom/kongzue/dialogx/util/DialogListBuilder;->create([Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/DialogListBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/DialogListBuilder;->show()Lcom/kongzue/dialogx/util/DialogListBuilder;
    move-result-object p0
    return-object p0
.end method
