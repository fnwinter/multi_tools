.class Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;
.super Ljava/lang/Object;
.source "EndCompoundLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/textfield/EndCompoundLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "EndIconDelegates"
.end annotation

.field private final customEndIconDrawableId:I

.field private final delegates:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/google/android/material/textfield/EndIconDelegate;",
      ">;"
    }
  .end annotation
.end field

.field private final endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;

.field private final passwordIconDrawableId:I

.method constructor <init>(Lcom/google/android/material/textfield/EndCompoundLayout;Landroidx/appcompat/widget/TintTypedArray;)V
  .registers 4
  .line 812
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 806
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->delegates:Landroid/util/SparseArray;
  .line 813
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
  .line 814
    sget p1, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconDrawable:I
    const/4 v0, 0
    invoke-virtual { p2, p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->customEndIconDrawableId:I
  .line 815
    sget p1, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleDrawable:I
  .line 816
    invoke-virtual { p2, p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->passwordIconDrawableId:I
    return-void
.end method

.method static synthetic access$500(Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;)I
  .registers 1
  .line 805
    iget p0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->customEndIconDrawableId:I
    return p0
.end method

.method private create(I)Lcom/google/android/material/textfield/EndIconDelegate;
  .registers 5
    const/4 v0, -1
    if-eq p1, v0, :L4
    if-eqz p1, :L3
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-ne p1, v0, :L0
  .line 835
    new-instance p1, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-direct { p1, v0 }, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    return-object p1
  :L0
  .line 841
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid end icon mode: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 833
    new-instance p1, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-direct { p1, v0 }, Lcom/google/android/material/textfield/ClearTextEndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    return-object p1
  :L2
  .line 831
    new-instance p1, Lcom/google/android/material/textfield/PasswordToggleEndIconDelegate;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    iget v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->passwordIconDrawableId:I
    invoke-direct { p1, v0, v1 }, Lcom/google/android/material/textfield/PasswordToggleEndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;I)V
    return-object p1
  :L3
  .line 839
    new-instance p1, Lcom/google/android/material/textfield/NoEndIconDelegate;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-direct { p1, v0 }, Lcom/google/android/material/textfield/NoEndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    return-object p1
  :L4
  .line 837
    new-instance p1, Lcom/google/android/material/textfield/CustomEndIconDelegate;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-direct { p1, v0 }, Lcom/google/android/material/textfield/CustomEndIconDelegate;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    return-object p1
.end method

.method get(I)Lcom/google/android/material/textfield/EndIconDelegate;
  .registers 4
  .line 820
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/textfield/EndIconDelegate;
    if-nez v0, :L0
  .line 822
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->create(I)Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v0
  .line 823
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v1, p1, v0 }, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V
  :L0
    return-object v0
.end method
