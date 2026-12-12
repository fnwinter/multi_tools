.class public Lcom/kongzue/dialogx/dialogs/PopNotification;
.super Lcom/kongzue/dialogx/interfaces/BaseDialog;
.implements Lcom/kongzue/dialogx/interfaces/NoTouchInterface;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
  }
.end annotation

.field public final static TIME_NO_AUTO_DISMISS_DELAY:I = -1

.field public static overrideEnterAnimRes:I = 0

.field public static overrideEnterDuration:J = -1L

.field public static overrideExitAnimRes:I = 0

.field public static overrideExitDuration:J = -1L

.field protected static popNotificationList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
.end field

.field protected align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;

.field protected autoDismissDelay:J

.field protected autoDismissTimer:Ljava/util/Timer;

.field protected autoTintIconInLightOrDarkMode:Z

.field protected backgroundRadius:F

.field protected bodyMargin:[I

.field protected buttonText:Ljava/lang/CharSequence;

.field protected buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;

.field protected dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
.end field

.field private dialogView:Landroid/view/View;

.field protected dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
.end field

.field protected enterAnimResId:I

.field protected exitAnimResId:I

.field protected iconBitmap:Landroid/graphics/Bitmap;

.field protected iconDrawable:Landroid/graphics/drawable/Drawable;

.field protected iconResId:I

.field protected iconSize:I

.field private isHide:Z

.field protected me:Lcom/kongzue/dialogx/dialogs/PopNotification;

.field protected message:Ljava/lang/CharSequence;

.field protected messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.field protected onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
.end field

.field protected onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
.end field

.field protected onPopNotificationClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
.end field

.field protected preRecycle:Z

.field protected tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;

.field protected title:Ljava/lang/CharSequence;

.field protected titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>()V
  .registers 4
  .line 99
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
    return-void
.end method

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 5
  .line 132
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 133
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId"
    }
  .end annotation
  .registers 6
  .line 136
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 137
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 138
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(III)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId"
    }
  .end annotation
  .registers 7
  .line 152
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 153
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 154
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 155
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId",
      "buttonTextResId"
    }
  .end annotation
  .registers 8
  .line 200
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 201
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 202
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 203
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 204
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIIILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId",
      "buttonTextResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IIII",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 207
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 208
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 209
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 210
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 211
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
  .line 212
    iput-object p5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(IIILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(III",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 193
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 194
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 195
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 196
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 197
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(IILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 174
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 175
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 176
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 177
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 169
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 170
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 171
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "iconResId",
      "title"
    }
  .end annotation
  .registers 6
  .line 141
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 142
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 143
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 180
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 181
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 182
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 183
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message"
    }
  .end annotation
  .registers 7
  .line 146
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 147
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 148
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 149
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 186
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 187
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 188
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 189
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 190
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message",
      "buttonText"
    }
  .end annotation
  .registers 8
  .line 215
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 216
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 217
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 218
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 219
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message",
      "buttonText",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 222
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 223
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 224
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 225
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 226
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
  .line 227
    iput-object p5, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 119
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 120
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 5
  .line 123
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 124
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 158
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 159
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 160
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "message"
    }
  .end annotation
  .registers 6
  .line 127
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 128
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 129
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 163
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;-><init>()V
  .line 72
    iput-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    const/4 v0, 0
  .line 74
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 75
    iput v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    const/4 v1, 1
  .line 80
    iput-boolean v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    const/high16 v2, -16512
  .line 82
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 95
    new-instance v2, Lcom/kongzue/dialogx/util/TextInfo;
    invoke-direct { v2 }, Lcom/kongzue/dialogx/util/TextInfo;-><init>()V
    invoke-virtual { v2, v1 }, Lcom/kongzue/dialogx/util/TextInfo;->setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    const/4 v1, -1
  .line 96
    filled-new-array { v1, v1, v1, v1 }, [I
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
  .line 811
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 164
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 165
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 166
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1000(Lcom/kongzue/dialogx/dialogs/PopNotification;I)V
  .registers 2
  .line 60
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->moveUp(I)V
    return-void
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/dialogs/PopNotification;I)I
  .registers 2
  .line 60
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return p1
.end method

.method static synthetic access$1100(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1200(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1300(Lcom/kongzue/dialogx/dialogs/PopNotification;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$1400(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  .registers 1
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->onDialogInit()V
    return-void
.end method

.method static synthetic access$1500(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1600(Lcom/kongzue/dialogx/dialogs/PopNotification;)I
  .registers 1
  .line 60
    iget p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return p0
.end method

.method static synthetic access$1700(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$1800(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$1900(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
  .registers 3
  .line 60
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->showText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$2000(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  .registers 1
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->onDialogRefreshUI()V
    return-void
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/dialogs/PopNotification;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
    return p1
.end method

.method static synthetic access$2100(Lcom/kongzue/dialogx/dialogs/PopNotification;)Z
  .registers 1
  .line 60
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismissAnimFlag:Z
    return p0
.end method

.method static synthetic access$2202(Lcom/kongzue/dialogx/dialogs/PopNotification;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismissAnimFlag:Z
    return p1
.end method

.method static synthetic access$2300(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  .registers 1
  .line 60
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->waitForDismiss()V
    return-void
.end method

.method static synthetic access$2400(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2500(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2600(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2700(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2800(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$2900(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3000(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/dialogs/PopNotification;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preShow:Z
    return p1
.end method

.method static synthetic access$3100(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3200(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3300(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method static synthetic access$3400(Ljava/lang/Runnable;J)V
  .registers 3
  .line 60
    invoke-static { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->runOnMainDelay(Ljava/lang/Runnable;J)V
    return-void
.end method

.method static synthetic access$3500(Lcom/kongzue/dialogx/dialogs/PopNotification;)Z
  .registers 1
  .line 60
    iget-boolean p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
    return p0
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/dialogs/PopNotification;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method static synthetic access$600(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  .registers 1
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->onDialogShow()V
    return-void
.end method

.method static synthetic access$702(Lcom/kongzue/dialogx/dialogs/PopNotification;Z)Z
  .registers 2
  .line 60
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
    return p1
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/dialogs/PopNotification;)Landroidx/lifecycle/LifecycleRegistry;
  .registers 1
  .line 60
    iget-object p0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->lifecycle:Landroidx/lifecycle/LifecycleRegistry;
    return-object p0
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 1
  .line 108
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 112
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopNotification;
    move-result-object p0
    return-object p0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 116
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
    move-result-object p0
    return-object p0
.end method

.method private moveUp(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "newDialogHeight"
    }
  .end annotation
  .registers 9
  .line 833
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    if-eqz v0, :L11
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v0
    if-eqz v0, :L11
  .line 834
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v0
  .line 835
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v1
    if-eqz v1, :L11
    if-nez v0, :L0
    goto/16 :L11
  :L0
  .line 836
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L1
  .line 837
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  :L1
  .line 838
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    if-nez v1, :L2
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  :L2
  .line 840
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v1
  .line 841
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v2
    instance-of v2, v2, Lcom/kongzue/dialogx/util/PopValueAnimator;
    if-eqz v2, :L3
  .line 842
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/util/PopValueAnimator;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->end()V
  .line 843
    invoke-virtual { v0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/util/PopValueAnimator;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->getEndValue()F
    move-result v1
  :L3
  .line 845
    sget-object v2, Lcom/kongzue/dialogx/dialogs/PopNotification$6;->$SwitchMap$com$kongzue$dialogx$interfaces$DialogXStyle$PopNotificationSettings$ALIGN:[I
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->ordinal()I
    move-result v3
    aget v2, v2, v3
    const v3, 1066192077
    const/4 v4, 2
    const/4 v5, 1
    if-eq v2, v5, :L7
    if-eq v2, v4, :L5
    const/4 v6, 3
    if-eq v2, v6, :L5
    const/4 v6, 4
    if-eq v2, v6, :L4
    const/4 v6, 5
    if-eq v2, v6, :L5
    const/4 p1, 0
    goto :L8
  :L4
    int-to-float p1, p1
    add-float/2addr v1, p1
  .line 850
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingTop()I
    move-result p1
    int-to-float p1, p1
    goto :L6
  :L5
    int-to-float p1, p1
    mul-float/2addr p1, v3
  :L6
    sub-float p1, v1, p1
    goto :L8
  :L7
    int-to-float p1, p1
    mul-float/2addr p1, v3
    add-float/2addr p1, v1
  :L8
  .line 858
    invoke-virtual { v0 }, Landroid/view/View;->getY()F
    move-result v1
    new-array v2, v4, [F
    const/4 v3, 0
    aput v1, v2, v3
    aput p1, v2, v5
    invoke-static { v2 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->ofFloat([F)Lcom/kongzue/dialogx/util/PopValueAnimator;
    move-result-object p1
  .line 859
    invoke-virtual { v0, p1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 860
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 873
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-nez v0, :L9
    const-wide/16 v0, 300
    goto :L10
  :L9
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  :L10
    invoke-virtual { p1, v0, v1 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 16384
    invoke-direct { v1, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 874
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->start()V
    nop
  :L11
    return-void
.end method

.method public static show(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 249
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(I)V
  .line 250
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(II)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId"
    }
  .end annotation
  .registers 3
  .line 255
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(II)V
  .line 256
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(III)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId"
    }
  .end annotation
  .registers 4
  .line 309
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(III)V
  .line 310
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(IIII)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId",
      "buttonTextResId"
    }
  .end annotation
  .registers 5
  .line 321
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(IIII)V
  .line 322
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(IIIILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId",
      "buttonTextResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IIII",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 12
  .line 327
    new-instance v6, Lcom/kongzue/dialogx/dialogs/PopNotification;
    move-object v0, v6
    move v1, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(IIIILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 328
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v6
.end method

.method public static show(IIILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "titleResId",
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(III",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 5
  .line 315
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(IIILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 316
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(IILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 4
  .line 279
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(IILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 280
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "titleResId",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 3
  .line 273
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 274
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "iconResId",
      "title"
    }
  .end annotation
  .registers 3
  .line 297
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILjava/lang/CharSequence;)V
  .line 298
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 4
  .line 285
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILjava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 286
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message"
    }
  .end annotation
  .registers 4
  .line 303
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 304
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 5
  .line 291
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 292
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message",
      "buttonText"
    }
  .end annotation
  .registers 5
  .line 333
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 334
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "iconResId",
      "title",
      "message",
      "buttonText",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 12
  .line 339
    new-instance v6, Lcom/kongzue/dialogx/dialogs/PopNotification;
    move-object v0, v6
    move v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 340
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v6
.end method

.method public static show(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 231
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 232
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 237
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(Ljava/lang/CharSequence;)V
  .line 238
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 3
  .line 261
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 262
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "message"
    }
  .end annotation
  .registers 3
  .line 243
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 244
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 4
  .line 267
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnBindView;)V
  .line 268
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object v0
.end method

.method private waitForDismiss()V
  .registers 3
    const/4 v0, 1
  .line 819
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
  .line 820
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-eqz v0, :L3
  .line 821
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 822
    iget-boolean v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->preRecycle:Z
    if-nez v1, :L0
    return-void
  :L1
  .line 826
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    sget-object v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 827
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss(Landroid/view/View;)V
    goto :L2
  :L3
    return-void
.end method

.method public autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "delay"
    }
  .end annotation
  .registers 5
  .line 445
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismissDelay:J
  .line 446
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismissTimer:Ljava/util/Timer;
    if-eqz v0, :L0
  .line 447
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
  :L0
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-gez v0, :L1
    return-object p0
  :L1
  .line 450
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismissTimer:Ljava/util/Timer;
  .line 451
    new-instance v1, Lcom/kongzue/dialogx/dialogs/PopNotification$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
    invoke-virtual { v0, v1, p1, p2 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-object p0
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 438
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public dismiss()V
  .registers 2
  .line 889
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getAlign()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  .registers 2
  .line 941
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    return-object v0
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 1081
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
    return v0
.end method

.method public getButtonText()Ljava/lang/CharSequence;
  .registers 2
  .line 997
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getButtonTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1042
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 930
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 931
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
  .registers 2
  .line 920
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    return-object v0
.end method

.method public getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 899
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    if-nez v0, :L0
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$5;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  :L0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1331
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 1097
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 1106
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-wide v0
.end method

.method public getIconBitmap()Landroid/graphics/Bitmap;
  .registers 2
  .line 1297
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconBitmap:Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public getIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1293
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getIconResId()I
  .registers 2
  .line 950
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
    return v0
.end method

.method public getIconSize()I
  .registers 2
  .line 971
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconSize:I
    return v0
.end method

.method public getMarginBottom()I
  .registers 3
  .line 1246
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 3
    aget v0, v0, v1
    return v0
.end method

.method public getMarginLeft()I
  .registers 3
  .line 1234
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 0
    aget v0, v0, v1
    return v0
.end method

.method public getMarginRight()I
  .registers 3
  .line 1242
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 2
    aget v0, v0, v1
    return v0
.end method

.method public getMarginTop()I
  .registers 3
  .line 1238
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 1
    aget v0, v0, v1
    return v0
.end method

.method public getMessage()Ljava/lang/CharSequence;
  .registers 2
  .line 981
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1032
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOnButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1052
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getOnPopNotificationClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1071
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onPopNotificationClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 1327
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
    return v0
.end method

.method public getTintIcon()Z
  .registers 3
  .line 1283
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
  .registers 2
  .line 1301
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTitleTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 1311
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
  .line 1168
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isHide:Z
  .line 1169
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 1170
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method

.method public iconError()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 3
    const/4 v0, 0
  .line 1272
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 1273
    sget v0, Lcom/kongzue/dialogx/R$mipmap;->ico_dialogx_error:I
  .line 1274
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->defaultIconError()I
    move-result v1
    if-eqz v1, :L0
  .line 1275
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->defaultIconError()I
    move-result v0
  :L0
    const/high16 v1, 16848
  .line 1277
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dip2px(F)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setIconSize(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 1278
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object p0
.end method

.method public iconSuccess()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 3
    const/4 v0, 0
  .line 1250
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 1251
    sget v0, Lcom/kongzue/dialogx/R$mipmap;->ico_dialogx_success:I
  .line 1252
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->defaultIconSuccess()I
    move-result v1
    if-eqz v1, :L0
  .line 1253
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->defaultIconSuccess()I
    move-result v0
  :L0
    const/high16 v1, 16848
  .line 1255
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dip2px(F)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setIconSize(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 1256
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object p0
.end method

.method public iconWarning()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 3
    const/4 v0, 0
  .line 1261
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 1262
    sget v0, Lcom/kongzue/dialogx/R$mipmap;->ico_dialogx_warning:I
  .line 1263
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->defaultIconWarning()I
    move-result v1
    if-eqz v1, :L0
  .line 1264
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->defaultIconWarning()I
    move-result v0
  :L0
    const/high16 v1, 16848
  .line 1266
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dip2px(F)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setIconSize(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 1267
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object p0
.end method

.method public isAutoTintIconInLightOrDarkMode()Z
  .registers 2
  .line 1061
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public noAutoDismiss()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 3
    const-wide/16 v0, -1
  .line 485
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-object p0
.end method

.method public refreshUI()V
  .registers 2
  .line 879
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 880
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->runOnMain(Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 2
  .line 935
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 936
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public resetAutoDismissTimer()V
  .registers 3
  .line 461
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismissDelay:J
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
    return-void
.end method

.method public restartDialog()V
  .registers 6
  .line 1116
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 1117
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 1118
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
  :L0
  .line 1120
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$3600(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/widget/RelativeLayout;
    move-result-object v0
    if-eqz v0, :L1
  .line 1121
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$3600(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/widget/RelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
  .line 1124
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopNotification:Z
    if-eqz v0, :L4
  .line 1126
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-eqz v0, :L2
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  .line 1127
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    if-eqz v0, :L4
  .line 1130
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
  :L4
  .line 1133
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-nez v0, :L5
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
  :L5
  .line 1134
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1136
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L6
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popnotification_material:I
    goto :L7
  :L6
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popnotification_material_dark:I
  :L7
  .line 1137
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L20
  .line 1138
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L8
  .line 1139
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->layout(Z)I
    move-result v0
  :L8
  .line 1141
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    if-nez v1, :L9
  .line 1142
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  :L9
  .line 1143
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->enterAnimResId(Z)I
    move-result v1
  .line 1144
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->exitAnimResId(Z)I
    move-result v2
  .line 1145
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
    if-nez v3, :L11
    sget v3, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideEnterAnimRes:I
    if-nez v3, :L11
    if-eqz v1, :L10
    goto :L12
  :L10
    sget v1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_enter:I
    goto :L12
  :L11
    move v1, v3
  :L12
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 1148
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    if-nez v1, :L14
    sget v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideExitAnimRes:I
    if-nez v1, :L14
    if-eqz v2, :L13
    goto :L15
  :L13
    sget v2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_exit:I
    goto :L15
  :L14
    move v2, v1
  :L15
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
  .line 1151
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-nez v1, :L16
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideEnterDuration:J
    goto :L17
  :L16
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  :L17
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  .line 1154
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    cmp-long v1, v1, v3
    if-nez v1, :L18
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideExitDuration:J
    goto :L19
  :L18
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
  :L19
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
  :L20
    const-wide/16 v1, 0
  .line 1158
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  .line 1159
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
  .line 1160
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
  .line 1161
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    if-eqz v0, :L21
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L21
  .line 1162
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show(Landroid/view/View;)V
    return-void
.end method

.method public setAlign(Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "align"
    }
  .end annotation
  .registers 2
  .line 945
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    return-object p0
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "enterResId",
      "exitResId"
    }
  .end annotation
  .registers 3
  .line 1175
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 1176
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    return-object p0
.end method

.method public setAutoTintIconInLightOrDarkMode(Z)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoTintIconInLightOrDarkMode"
    }
  .end annotation
  .registers 2
  .line 1065
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoTintIconInLightOrDarkMode:Z
  .line 1066
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 1085
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
  .line 1086
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColorResId"
    }
  .end annotation
  .registers 2
  .line 1091
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundColor:I
  .line 1092
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setButton(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonTextResId"
    }
  .end annotation
  .registers 2
  .line 1007
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
  .line 1008
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setButton(ILcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "buttonTextResId",
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 3
  .line 1020
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
  .line 1021
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 1022
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setButton(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 1027
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonText"
    }
  .end annotation
  .registers 2
  .line 1001
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
  .line 1002
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "buttonText",
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 3
  .line 1013
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonText:Ljava/lang/CharSequence;
  .line 1014
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 1015
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setButtonTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonTextInfo"
    }
  .end annotation
  .registers 2
  .line 1046
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->buttonTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1047
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBindView"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBindView<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 924
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 925
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 1196
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogLifecycleCallback"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 3
  .line 904
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 905
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  :L0
    return-object p0
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 1335
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1101
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    return-object p0
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterResId"
    }
  .end annotation
  .registers 2
  .line 1181
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
    return-object p0
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 1110
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    return-object p0
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitResId"
    }
  .end annotation
  .registers 2
  .line 1186
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    return-object p0
.end method

.method public setIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bitmap"
    }
  .end annotation
  .registers 2
  .line 960
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconBitmap:Landroid/graphics/Bitmap;
  .line 961
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "iconDrawable"
    }
  .end annotation
  .registers 2
  .line 966
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconDrawable:Landroid/graphics/drawable/Drawable;
    return-object p0
.end method

.method public setIconResId(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "iconResId"
    }
  .end annotation
  .registers 2
  .line 954
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconResId:I
  .line 955
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setIconSize(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "iconSize"
    }
  .end annotation
  .registers 2
  .line 975
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->iconSize:I
  .line 976
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMargin(IIII)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "left",
      "top",
      "right",
      "bottom"
    }
  .end annotation
  .registers 7
  .line 1201
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 0
    aput p1, v0, v1
    const/4 p1, 1
  .line 1202
    aput p2, v0, p1
    const/4 p1, 2
  .line 1203
    aput p3, v0, p1
    const/4 p1, 3
  .line 1204
    aput p4, v0, p1
  .line 1205
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMarginBottom(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bottom"
    }
  .end annotation
  .registers 4
  .line 1228
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 3
    aput p1, v0, v1
  .line 1229
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMarginLeft(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "left"
    }
  .end annotation
  .registers 4
  .line 1210
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 0
    aput p1, v0, v1
  .line 1211
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMarginRight(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "right"
    }
  .end annotation
  .registers 4
  .line 1222
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 2
    aput p1, v0, v1
  .line 1223
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMarginTop(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "top"
    }
  .end annotation
  .registers 4
  .line 1216
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->bodyMargin:[I
    const/4 v1, 1
    aput p1, v0, v1
  .line 1217
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMessage(I)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 991
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 992
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 985
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->message:Ljava/lang/CharSequence;
  .line 986
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 1036
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1037
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setOnButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 1056
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    return-object p0
.end method

.method public setOnPopNotificationClickListener(Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onPopNotificationClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/PopNotification;"
    }
  .end annotation
  .registers 2
  .line 1075
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->onPopNotificationClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
  .line 1076
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 1321
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->backgroundRadius:F
  .line 1322
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 910
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    return-object p0
.end method

.method public setTheme(Lcom/kongzue/dialogx/DialogX$THEME;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "theme"
    }
  .end annotation
  .registers 2
  .line 915
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->theme:Lcom/kongzue/dialogx/DialogX$THEME;
    return-object p0
.end method

.method public setTintIcon(Z)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tintIcon"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 1287
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->tintIcon:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 1288
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 1305
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->title:Ljava/lang/CharSequence;
  .line 1306
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 1315
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 1316
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->refreshUI()V
    return-object p0
.end method

.method public show()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 6
  .line 345
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isHide:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 346
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogView()Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    return-object p0
  :L0
  .line 349
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 350
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L20
  .line 351
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopNotification:Z
    if-eqz v0, :L3
  .line 353
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 354
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    if-eqz v0, :L3
  .line 357
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
  :L3
  .line 360
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-nez v0, :L4
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
  :L4
  .line 361
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 362
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L5
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popnotification_material:I
    goto :L6
  :L5
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popnotification_material_dark:I
  :L6
  .line 363
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L19
  .line 364
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L7
  .line 365
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->layout(Z)I
    move-result v0
  :L7
  .line 367
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    if-nez v1, :L8
  .line 368
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  :L8
  .line 369
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->enterAnimResId(Z)I
    move-result v1
  .line 370
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->exitAnimResId(Z)I
    move-result v2
  .line 371
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
    if-nez v3, :L10
    sget v3, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideEnterAnimRes:I
    if-nez v3, :L10
    if-eqz v1, :L9
    goto :L11
  :L9
    sget v1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_enter:I
    goto :L11
  :L10
    move v1, v3
  :L11
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 374
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    if-nez v1, :L13
    sget v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideExitAnimRes:I
    if-nez v1, :L13
    if-eqz v2, :L12
    goto :L14
  :L12
    sget v2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_exit:I
    goto :L14
  :L13
    move v2, v1
  :L14
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
  .line 377
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-nez v1, :L15
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideEnterDuration:J
    goto :L16
  :L15
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  :L16
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  .line 380
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    cmp-long v1, v1, v3
    if-nez v1, :L17
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideExitDuration:J
    goto :L18
  :L17
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
  :L18
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
  :L19
  .line 384
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
  .line 385
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
  .line 386
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    if-eqz v0, :L20
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L20
  .line 388
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show(Landroid/view/View;)V
    return-object p0
.end method

.method public show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "activity"
    }
  .end annotation
  .registers 7
  .line 393
    invoke-super { p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->beforeShow()V
  .line 394
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    if-eqz v0, :L19
  .line 395
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->onlyOnePopNotification:Z
    if-eqz v0, :L2
  .line 397
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L0
  .line 398
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/dialogs/PopNotification;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
  .line 401
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
  :L2
  .line 404
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    if-nez v0, :L3
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
  :L3
  .line 405
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->popNotificationList:Ljava/util/List;
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 406
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L4
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popnotification_material:I
    goto :L5
  :L4
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_popnotification_material_dark:I
  :L5
  .line 407
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    if-eqz v1, :L18
  .line 408
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->layout(Z)I
    move-result v1
    if-eqz v1, :L6
  .line 409
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->layout(Z)I
    move-result v0
  :L6
  .line 411
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    if-nez v1, :L7
  .line 412
    sget-object v1, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->TOP:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    iput-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->align:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  :L7
  .line 413
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->enterAnimResId(Z)I
    move-result v1
  .line 414
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->isLightTheme()Z
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;->exitAnimResId(Z)I
    move-result v2
  .line 415
    iget v3, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
    if-nez v3, :L9
    sget v3, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideEnterAnimRes:I
    if-nez v3, :L9
    if-eqz v1, :L8
    goto :L10
  :L8
    sget v1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_enter:I
    goto :L10
  :L9
    move v1, v3
  :L10
    iput v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  .line 418
    iget v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    if-nez v1, :L12
    sget v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideExitAnimRes:I
    if-nez v1, :L12
    if-eqz v2, :L11
    goto :L13
  :L11
    sget v2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_exit:I
    goto :L13
  :L12
    move v2, v1
  :L13
    iput v2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
  .line 421
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-nez v1, :L14
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideEnterDuration:J
    goto :L15
  :L14
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  :L15
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimDuration:J
  .line 424
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
    cmp-long v1, v1, v3
    if-nez v1, :L16
    sget-wide v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->overrideExitDuration:J
    goto :L17
  :L16
    iget-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
  :L17
    iput-wide v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimDuration:J
  :L18
  .line 428
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
  .line 429
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
  .line 430
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    if-eqz v0, :L19
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L19
  .line 432
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->dialogView:Landroid/view/View;
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show(Landroid/app/Activity;Landroid/view/View;)V
    return-object p0
.end method

.method public bridge synthetic show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 60
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
    move-result-object v0
    return-object v0
.end method

.method public showAlways()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 2
  .line 481
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->noAutoDismiss()Lcom/kongzue/dialogx/dialogs/PopNotification;
    move-result-object v0
    return-object v0
.end method

.method public showLong()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 3
    const-wide/16 v0, 3500
  .line 473
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 474
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preShow:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
    if-nez v0, :L0
  .line 475
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
  :L0
    return-object p0
.end method

.method public showShort()Lcom/kongzue/dialogx/dialogs/PopNotification;
  .registers 3
    const-wide/16 v0, 2000
  .line 465
    invoke-virtual { p0, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->autoDismiss(J)Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 466
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->preShow:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification;->isShow:Z
    if-nez v0, :L0
  .line 467
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->show()Lcom/kongzue/dialogx/dialogs/PopNotification;
  :L0
    return-object p0
.end method

.method protected shutdown()V
  .registers 1
  .line 1192
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->dismiss()V
    return-void
.end method
