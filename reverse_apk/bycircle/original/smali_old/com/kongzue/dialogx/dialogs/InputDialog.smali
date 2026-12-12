.class public Lcom/kongzue/dialogx/dialogs/InputDialog;
.super Lcom/kongzue/dialogx/dialogs/MessageDialog;
.source "InputDialog.java"

.method protected constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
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
      "titleResId",
      "messageResId",
      "okTextResId"
    }
  .end annotation
  .registers 5
  .line 56
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 57
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 58
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 59
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 60
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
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
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId"
    }
  .end annotation
  .registers 6
  .line 83
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 84
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 85
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 86
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 87
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 88
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId",
      "otherTextResId"
    }
  .end annotation
  .registers 7
  .line 127
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 128
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 129
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 130
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 131
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 132
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 133
    invoke-virtual { p0, p5 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(IIIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId",
      "otherTextResId",
      "inputTextResId"
    }
  .end annotation
  .registers 8
  .line 158
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 159
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 160
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 161
    invoke-virtual { p0, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 162
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 163
    invoke-virtual { p0, p4 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 164
    invoke-virtual { p0, p5 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
  .line 165
    invoke-virtual { p0, p6 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputText:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText"
    }
  .end annotation
  .registers 5
  .line 49
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 50
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 51
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 52
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 53
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText"
    }
  .end annotation
  .registers 6
  .line 75
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 76
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 77
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 78
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 79
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 80
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "otherText"
    }
  .end annotation
  .registers 7
  .line 118
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 119
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 120
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 121
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 122
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 123
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 124
    iput-object p5, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "otherText",
      "inputText"
    }
  .end annotation
  .registers 8
  .line 148
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 149
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 150
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 151
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 152
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 153
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 154
    iput-object p5, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
  .line 155
    iput-object p6, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputText:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "inputText"
    }
  .end annotation
  .registers 7
  .line 103
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;-><init>()V
  .line 104
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->cancelable:Z
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
  .line 105
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 106
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 107
    iput-object p3, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 108
    iput-object p4, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 109
    iput-object p5, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputText:Ljava/lang/String;
    return-void
.end method

.method public static build()Lcom/kongzue/dialogx/dialogs/InputDialog;
  .registers 1
  .line 36
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>()V
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "style"
    }
  .end annotation
  .registers 2
  .line 40
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>()V
  .line 41
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setStyle(Lcom/kongzue/dialogx/interfaces/DialogXStyle;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static build(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/InputDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 46
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>()V
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(III)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId"
    }
  .end annotation
  .registers 4
  .line 70
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(III)V
  .line 71
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(IIII)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId"
    }
  .end annotation
  .registers 5
  .line 98
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(IIII)V
  .line 99
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(IIIII)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId",
      "otherTextResId"
    }
  .end annotation
  .registers 12
  .line 143
    new-instance v6, Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-object v0, v6
    move v1, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(IIIII)V
  .line 144
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v6
.end method

.method public static show(IIIIII)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "titleResId",
      "messageResId",
      "okTextResId",
      "cancelTextResId",
      "otherTextResId",
      "inputTextResId"
    }
  .end annotation
  .registers 14
  .line 175
    new-instance v7, Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-object v0, v7
    move v1, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    move v6, p5
    invoke-direct/range { v0 .. v6 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(IIIIII)V
  .line 176
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v7
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText"
    }
  .end annotation
  .registers 4
  .line 64
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0, p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 65
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText"
    }
  .end annotation
  .registers 5
  .line 92
    new-instance v0, Lcom/kongzue/dialogx/dialogs/InputDialog;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 93
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v0
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "otherText"
    }
  .end annotation
  .registers 12
  .line 137
    new-instance v6, Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-object v0, v6
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .line 138
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v6
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "otherText",
      "inputText"
    }
  .end annotation
  .registers 14
  .line 169
    new-instance v7, Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-object v0, v7
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    move-object v6, p5
    invoke-direct/range { v0 .. v6 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V
  .line 170
    invoke-virtual { v7 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v7
.end method

.method public static show(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "title",
      "message",
      "okText",
      "cancelText",
      "inputText"
    }
  .end annotation
  .registers 12
  .line 113
    new-instance v6, Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-object v0, v6
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/kongzue/dialogx/dialogs/InputDialog;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)V
  .line 114
    invoke-virtual { v6 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show()Lcom/kongzue/dialogx/dialogs/MessageDialog;
    return-object v6
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 182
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

.method public getBackgroundColor()I
  .registers 2
  .line 506
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->backgroundColor:I
    return v0
.end method

.method public getButtonOrientation()I
  .registers 2
  .line 445
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->buttonOrientation:I
    return v0
.end method

.method public getCancelButton()Ljava/lang/CharSequence;
  .registers 2
  .line 221
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getCancelTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 415
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
  .registers 2
  .line 495
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 496
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method public getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 636
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object v0
.end method

.method public getEnterAnimDuration()J
  .registers 3
  .line 528
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->enterAnimDuration:J
    return-wide v0
.end method

.method public getExitAnimDuration()J
  .registers 3
  .line 537
    iget-wide v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->exitAnimDuration:J
    return-wide v0
.end method

.method public getInputCancelButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
  .registers 2
  .line 300
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
    return-object v0
.end method

.method public getInputHintText()Ljava/lang/String;
  .registers 2
  .line 369
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputHintText:Ljava/lang/String;
    return-object v0
.end method

.method public getInputInfo()Lcom/kongzue/dialogx/util/InputInfo;
  .registers 2
  .line 435
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    return-object v0
.end method

.method public getInputOkButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 291
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
    return-object v0
.end method

.method public getInputOtherButtonClickListener()Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
  .registers 2
  .line 309
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
    return-object v0
.end method

.method public getInputText()Ljava/lang/String;
  .registers 2
  .line 350
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 351
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 353
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputText:Ljava/lang/String;
    return-object v0
.end method

.method public getMessage()Ljava/lang/CharSequence;
  .registers 2
  .line 334
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getMessageTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 395
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOkButton()Ljava/lang/CharSequence;
  .registers 2
  .line 186
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getOkTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 405
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getOnBackPressedListener()Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 471
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 603
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getOtherButton()Ljava/lang/CharSequence;
  .registers 2
  .line 256
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getOtherTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 425
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public getTitle()Ljava/lang/CharSequence;
  .registers 2
  .line 318
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTitleTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 385
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public isAutoShowInputKeyboard()Z
  .registers 2
  .line 480
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->autoShowInputKeyboard:Z
    return v0
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 594
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->bkgInterceptTouch:Z
    return v0
.end method

.method public isCancelable()Z
  .registers 5
  .line 455
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L2
  .line 456
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    return v1
  :L2
  .line 458
    sget-object v0, Lcom/kongzue/dialogx/dialogs/InputDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-eqz v0, :L5
  .line 459
    sget-object v0, Lcom/kongzue/dialogx/dialogs/InputDialog;->overrideCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    sget-object v3, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    if-ne v0, v3, :L3
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
  :L5
  .line 461
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelable:Z
    return v0
.end method

.method public removeCustomView()Lcom/kongzue/dialogx/dialogs/InputDialog;
  .registers 2
  .line 500
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->clean()V
  .line 501
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic removeCustomView()Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .registers 2
  .line 29
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->removeCustomView()Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object v0
    return-object v0
.end method

.method public restartDialog()V
  .registers 5
  .line 547
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L0
  .line 548
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->dismiss(Landroid/view/View;)V
    const/4 v0, 0
  .line 549
    iput-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->isShow:Z
  :L0
  .line 551
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    if-eqz v0, :L1
  .line 552
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->removeAllViews()V
  :L1
  .line 554
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->style:Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->layout(Z)I
    move-result v0
    if-nez v0, :L3
  .line 555
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->isLightTheme()Z
    move-result v0
    if-eqz v0, :L2
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material:I
    goto :L3
  :L2
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_material_dark:I
  :L3
  .line 557
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getInputText()Ljava/lang/String;
    move-result-object v1
    const-wide/16 v2, 0
  .line 558
    iput-wide v2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->enterAnimDuration:J
  .line 559
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->createView(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
  .line 560
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
    invoke-direct { v0, p0, v2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/view/View;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
  .line 561
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L4
  .line 562
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogView:Landroid/view/View;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->show(Landroid/view/View;)V
  .line 563
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setInputText(Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    return-void
.end method

.method public setAnimResId(II)Lcom/kongzue/dialogx/dialogs/InputDialog;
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
  .line 567
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->customEnterAnimResId:I
  .line 568
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->customExitAnimResId:I
    return-object p0
.end method

.method public bridge synthetic setAnimResId(II)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "enterResId",
      "exitResId"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setAnimResId(II)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setAutoShowInputKeyboard(Z)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoShowInputKeyboard"
    }
  .end annotation
  .registers 2
  .line 484
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->autoShowInputKeyboard:Z
    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 510
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->backgroundColor:I
  .line 511
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "backgroundColor"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setBackgroundColor(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "backgroundColorResId"
    }
  .end annotation
  .registers 2
  .line 516
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getColor(I)I
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->backgroundColor:I
  .line 517
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "backgroundColorResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setBackgroundColorRes(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 598
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public bridge synthetic setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setButtonOrientation(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buttonOrientation"
    }
  .end annotation
  .registers 2
  .line 449
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->buttonOrientation:I
  .line 450
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setButtonOrientation(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "buttonOrientation"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setButtonOrientation(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setCancelButton(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextResId"
    }
  .end annotation
  .registers 2
  .line 231
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 232
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(ILcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "cancelTextResId",
      "cancelButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 3
  .line 249
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 250
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 251
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 237
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 225
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 226
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setCancelButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "cancelText",
      "cancelButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 3
  .line 242
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelText:Ljava/lang/CharSequence;
  .line 243
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 244
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCancelButton(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelTextResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setCancelButton(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setCancelButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setCancelButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 304
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelTextInfo"
    }
  .end annotation
  .registers 2
  .line 419
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->cancelTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 420
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelTextInfo"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setCancelTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setCancelable(Z)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 465
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->TRUE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
    goto :L1
  :L0
    sget-object p1, Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;->FALSE:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  :L1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->privateCancelable:Lcom/kongzue/dialogx/interfaces/BaseDialog$BOOLEAN;
  .line 466
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCancelable(Z)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "cancelable"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/InputDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 489
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
  .line 490
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBindView"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 589
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public bridge synthetic setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/InputDialog;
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 640
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public bridge synthetic setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 532
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->enterAnimDuration:J
    return-object p0
.end method

.method public bridge synthetic setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "enterAnimDuration"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setEnterAnimDuration(J)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enterResId"
    }
  .end annotation
  .registers 2
  .line 573
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->customEnterAnimResId:I
    return-object p0
.end method

.method public bridge synthetic setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "enterResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setEnterAnimResId(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 541
    iput-wide p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->exitAnimDuration:J
    return-object p0
.end method

.method public bridge synthetic setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "exitAnimDuration"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setExitAnimDuration(J)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "exitResId"
    }
  .end annotation
  .registers 2
  .line 578
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->customExitAnimResId:I
    return-object p0
.end method

.method public bridge synthetic setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "exitResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setExitAnimResId(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setInputHintText(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inputHintTextResId"
    }
  .end annotation
  .registers 2
  .line 379
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputHintText:Ljava/lang/String;
  .line 380
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setInputHintText(Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inputHintText"
    }
  .end annotation
  .registers 2
  .line 373
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputHintText:Ljava/lang/String;
  .line 374
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setInputInfo(Lcom/kongzue/dialogx/util/InputInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inputInfo"
    }
  .end annotation
  .registers 2
  .line 439
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
  .line 440
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setInputText(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inputTextResId"
    }
  .end annotation
  .registers 2
  .line 363
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputText:Ljava/lang/String;
  .line 364
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setInputText(Ljava/lang/String;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inputText"
    }
  .end annotation
  .registers 2
  .line 357
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->inputText:Ljava/lang/String;
  .line 358
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setMaskColor(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 522
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->maskColor:I
  .line 523
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMaskColor(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "maskColor"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 583
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->maxWidth:I
  .line 584
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setMessage(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 344
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 345
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 338
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->message:Ljava/lang/CharSequence;
  .line 339
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMessage(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setMessage(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "message"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setMessage(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 399
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->messageTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 400
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "messageTextInfo"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setMessageTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOkButton(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okTextResId"
    }
  .end annotation
  .registers 2
  .line 196
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 197
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(ILcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "okTextResId",
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 3
  .line 214
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 215
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 216
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 202
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okText"
    }
  .end annotation
  .registers 2
  .line 190
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 191
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setOkButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "okText",
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 3
  .line 207
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okText:Ljava/lang/CharSequence;
  .line 208
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 209
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOkButton(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "okTextResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOkButton(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "okText"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOkButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOkButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 295
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOkTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "okTextInfo"
    }
  .end annotation
  .registers 2
  .line 409
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->okTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 410
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOkTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "okTextInfo"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOkTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 475
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    return-object p0
.end method

.method public bridge synthetic setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 607
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public bridge synthetic setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOtherButton(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherTextResId"
    }
  .end annotation
  .registers 2
  .line 266
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
  .line 267
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(ILcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "otherTextResId",
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 3
  .line 284
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
  .line 285
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 286
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 272
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherText"
    }
  .end annotation
  .registers 2
  .line 260
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
  .line 261
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setOtherButton(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "otherText",
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/CharSequence;",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 3
  .line 277
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherText:Ljava/lang/CharSequence;
  .line 278
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
  .line 279
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOtherButton(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "otherTextResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOtherButton(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "otherText"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOtherButton(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOtherButtonClickListener(Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherButtonClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener<",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/InputDialog;"
    }
  .end annotation
  .registers 2
  .line 313
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    return-object p0
.end method

.method public setOtherTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "otherTextInfo"
    }
  .end annotation
  .registers 2
  .line 429
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->otherTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 430
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOtherTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "otherTextInfo"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setOtherTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 612
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->backgroundRadius:F
  .line 613
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setRadius(F)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setRadius(F)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setTitle(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 328
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getString(I)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 329
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 322
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->title:Ljava/lang/CharSequence;
  .line 323
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setTitle(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setTitle(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setTitle(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIconResId"
    }
  .end annotation
  .registers 3
  .line 624
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 625
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 4
  .line 618
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 619
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 630
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->titleIcon:Landroid/graphics/drawable/Drawable;
  .line 631
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleIconResId"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setTitleIcon(I)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setTitleIcon(Landroid/graphics/Bitmap;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setTitleIcon(Landroid/graphics/drawable/Drawable;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method

.method public setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 389
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/InputDialog;->titleTextInfo:Lcom/kongzue/dialogx/util/TextInfo;
  .line 390
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/MessageDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "titleTextInfo"
    }
  .end annotation
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/InputDialog;->setTitleTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/dialogs/InputDialog;
    move-result-object p1
    return-object p1
.end method
