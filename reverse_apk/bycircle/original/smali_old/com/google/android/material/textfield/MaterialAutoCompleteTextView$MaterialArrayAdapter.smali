.class Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
.super Landroid/widget/ArrayAdapter;
.source "MaterialAutoCompleteTextView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "MaterialArrayAdapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Landroid/widget/ArrayAdapter<",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.field private pressedRippleColor:Landroid/content/res/ColorStateList;

.field private selectedItemRippleOverlaidColor:Landroid/content/res/ColorStateList;

.field final synthetic this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;

.method constructor <init>(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;Landroid/content/Context;I[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      0,
      0,
      0
    }
    names = {
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 5
  .line 529
    iput-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 530
    invoke-direct { p0, p2, p3, p4 }, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V
  .line 531
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->updateSelectedItemColorStateList()V
    return-void
.end method

.method private createItemSelectedColorStateList()Landroid/content/res/ColorStateList;
  .registers 7
  .line 578
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->hasSelectedColor()Z
    move-result v0
    if-eqz v0, :L1
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->hasSelectedRippleColor()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    const v0, 16843623
    const v1, -16842919
  .line 581
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    const v2, 16842913
  .line 582
    filled-new-array { v2, v1 }, [I
    move-result-object v1
  .line 584
    iget-object v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 585
    invoke-static { v2 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$300(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroid/content/res/ColorStateList;
    move-result-object v2
    const/4 v3, 0
    invoke-virtual { v2, v1, v3 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v2
  .line 586
    iget-object v4, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 587
    invoke-static { v4 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$300(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroid/content/res/ColorStateList;
    move-result-object v4
    invoke-virtual { v4, v0, v3 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v4
  .line 589
    iget-object v5, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 591
    invoke-static { v5 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$200(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)I
    move-result v5
    invoke-static { v5, v2 }, Lcom/google/android/material/color/MaterialColors;->layer(II)I
    move-result v2
    iget-object v5, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 592
    invoke-static { v5 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$200(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)I
    move-result v5
    invoke-static { v5, v4 }, Lcom/google/android/material/color/MaterialColors;->layer(II)I
    move-result v4
    iget-object v5, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 593
    invoke-static { v5 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$200(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)I
    move-result v5
    filled-new-array { v2, v4, v5 }, [I
    move-result-object v2
  .line 595
    new-array v3, v3, [I
    filled-new-array { v1, v0, v3 }, [[I
    move-result-object v0
  .line 597
    new-instance v1, Landroid/content/res/ColorStateList;
    invoke-direct { v1, v0, v2 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object v1
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method private getSelectedItemDrawable()Landroid/graphics/drawable/Drawable;
  .registers 5
  .line 554
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->hasSelectedColor()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 562
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    iget-object v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { v2 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$200(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)I
    move-result v2
    invoke-direct { v0, v2 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
  .line 563
    iget-object v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->pressedRippleColor:Landroid/content/res/ColorStateList;
    if-eqz v2, :L1
  .line 569
    iget-object v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->selectedItemRippleOverlaidColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 570
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;
    iget-object v3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->pressedRippleColor:Landroid/content/res/ColorStateList;
    invoke-direct { v2, v3, v0, v1 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-object v2
  :L1
    return-object v0
.end method

.method private hasSelectedColor()Z
  .registers 2
  .line 618
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$200(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)I
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private hasSelectedRippleColor()Z
  .registers 2
  .line 622
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-static { v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$300(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroid/content/res/ColorStateList;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private sanitizeDropdownItemSelectedRippleColor()Landroid/content/res/ColorStateList;
  .registers 4
  .line 601
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->hasSelectedRippleColor()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
    const v0, 16842919
  .line 607
    filled-new-array { v0 }, [I
    move-result-object v0
  .line 608
    iget-object v1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 610
    invoke-static { v1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->access$300(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroid/content/res/ColorStateList;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v1, v0, v2 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v1
    filled-new-array { v1, v2 }, [I
    move-result-object v1
  .line 613
    new-array v2, v2, [I
    filled-new-array { v0, v2 }, [[I
    move-result-object v0
  .line 614
    new-instance v2, Landroid/content/res/ColorStateList;
    invoke-direct { v2, v0, v1 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object v2
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
  .registers 5
  .line 541
    invoke-super { p0, p1, p2, p3 }, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p1
  .line 543
    instance-of p2, p1, Landroid/widget/TextView;
    if-eqz p2, :L2
  .line 544
    move-object p2, p1
    check-cast p2, Landroid/widget/TextView;
  .line 545
    iget-object p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->this$0:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-virtual { p3 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getText()Landroid/text/Editable;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p3, v0 }, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z
    move-result p3
    if-eqz p3, :L0
  .line 546
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->getSelectedItemDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p3
    goto :L1
  :L0
    const/4 p3, 0
  :L1
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L2
    return-object p1
.end method

.method updateSelectedItemColorStateList()V
  .registers 2
  .line 535
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->sanitizeDropdownItemSelectedRippleColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->pressedRippleColor:Landroid/content/res/ColorStateList;
  .line 536
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->createItemSelectedColorStateList()Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->selectedItemRippleOverlaidColor:Landroid/content/res/ColorStateList;
    return-void
.end method
