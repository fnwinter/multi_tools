package com.google.android.material.button;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.shape.AbsoluteCornerSize;
import com.google.android.material.shape.CornerSize;
import com.google.android.material.shape.ShapeAppearanceModel;
import com.google.android.material.shape.StateListCornerSize;
import com.google.android.material.shape.StateListShapeAppearanceModel;
import com.google.android.material.shape.StateListSizeChange;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.TreeMap;

public class MaterialButtonGroup extends LinearLayout {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_MaterialButtonGroup;
  
  private static final String LOG_TAG = "MButtonGroup";
  
  private StateListSizeChange buttonSizeChange;
  
  private Integer[] childOrder;
  
  private final Comparator<MaterialButton> childOrderComparator = new MaterialButtonGroup$$ExternalSyntheticLambda0(this);
  
  private boolean childShapesDirty = true;
  
  private StateListShapeAppearanceModel groupStateListShapeAppearance;
  
  StateListCornerSize innerCornerSize;
  
  private final List<ShapeAppearanceModel> originalChildShapeAppearanceModels = new ArrayList<>();
  
  private final List<StateListShapeAppearanceModel> originalChildStateListShapeAppearanceModels = new ArrayList<>();
  
  private final PressedStateTracker pressedStateTracker = new PressedStateTracker();
  
  private int spacing;
  
  public MaterialButtonGroup(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialButtonGroup(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialButtonGroupStyle);
  }
  
  public MaterialButtonGroup(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    paramContext = getContext();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(paramContext, paramAttributeSet, R.styleable.MaterialButtonGroup, paramInt, i, new int[0]);
    if (typedArray.hasValue(R.styleable.MaterialButtonGroup_buttonSizeChange))
      this.buttonSizeChange = StateListSizeChange.create(paramContext, typedArray, R.styleable.MaterialButtonGroup_buttonSizeChange); 
    if (typedArray.hasValue(R.styleable.MaterialButtonGroup_shapeAppearance)) {
      StateListShapeAppearanceModel stateListShapeAppearanceModel = StateListShapeAppearanceModel.create(paramContext, typedArray, R.styleable.MaterialButtonGroup_shapeAppearance);
      this.groupStateListShapeAppearance = stateListShapeAppearanceModel;
      if (stateListShapeAppearanceModel == null)
        this.groupStateListShapeAppearance = (new StateListShapeAppearanceModel.Builder(ShapeAppearanceModel.builder(paramContext, typedArray.getResourceId(R.styleable.MaterialButtonGroup_shapeAppearance, 0), typedArray.getResourceId(R.styleable.MaterialButtonGroup_shapeAppearanceOverlay, 0)).build())).build(); 
    } 
    if (typedArray.hasValue(R.styleable.MaterialButtonGroup_innerCornerSize))
      this.innerCornerSize = StateListCornerSize.create(paramContext, typedArray, R.styleable.MaterialButtonGroup_innerCornerSize, (CornerSize)new AbsoluteCornerSize(0.0F)); 
    this.spacing = typedArray.getDimensionPixelSize(R.styleable.MaterialButtonGroup_android_spacing, 0);
    setChildrenDrawingOrderEnabled(true);
    setEnabled(typedArray.getBoolean(R.styleable.MaterialButtonGroup_android_enabled, true));
    typedArray.recycle();
  }
  
  private void adjustChildMarginsAndUpdateLayout() {
    int j = getFirstVisibleChildIndex();
    if (j == -1)
      return; 
    for (int i = j + 1; i < getChildCount(); i++) {
      byte b;
      MaterialButton materialButton1 = getChildButton(i);
      MaterialButton materialButton2 = getChildButton(i - 1);
      if (this.spacing <= 0) {
        b = Math.min(materialButton1.getStrokeWidth(), materialButton2.getStrokeWidth());
        materialButton1.setShouldDrawSurfaceColorStroke(true);
        materialButton2.setShouldDrawSurfaceColorStroke(true);
      } else {
        materialButton1.setShouldDrawSurfaceColorStroke(false);
        materialButton2.setShouldDrawSurfaceColorStroke(false);
        b = 0;
      } 
      LinearLayout.LayoutParams layoutParams = buildLayoutParams((View)materialButton1);
      if (getOrientation() == 0) {
        layoutParams.setMarginEnd(0);
        layoutParams.setMarginStart(this.spacing - b);
        layoutParams.topMargin = 0;
      } else {
        layoutParams.bottomMargin = 0;
        layoutParams.topMargin = this.spacing - b;
        layoutParams.setMarginStart(0);
      } 
      materialButton1.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
    resetChildMargins(j);
  }
  
  private void adjustChildSizeChange() {
    if (this.buttonSizeChange != null && getChildCount() != 0) {
      int j = getFirstVisibleChildIndex();
      int m = getLastVisibleChildIndex();
      int i = Integer.MAX_VALUE;
      int k;
      for (k = j; k <= m; k++) {
        if (isChildVisible(k)) {
          int i1 = getButtonAllowedWidthIncrease(k);
          int n = i1;
          if (k != j) {
            n = i1;
            if (k != m)
              n = i1 / 2; 
          } 
          i = Math.min(i, n);
        } 
      } 
      for (k = j; k <= m; k++) {
        if (isChildVisible(k)) {
          int n;
          getChildButton(k).setSizeChange(this.buttonSizeChange);
          MaterialButton materialButton = getChildButton(k);
          if (k == j || k == m) {
            n = i;
          } else {
            n = i * 2;
          } 
          materialButton.setWidthChangeMax(n);
        } 
      } 
    } 
  }
  
  private int getButtonAllowedWidthIncrease(int paramInt) {
    int i;
    boolean bool1 = isChildVisible(paramInt);
    boolean bool = false;
    if (!bool1 || this.buttonSizeChange == null)
      return 0; 
    MaterialButton materialButton = getChildButton(paramInt);
    int j = Math.max(0, this.buttonSizeChange.getMaxWidthChange(materialButton.getWidth()));
    materialButton = getPrevVisibleChildButton(paramInt);
    if (materialButton == null) {
      i = 0;
    } else {
      i = materialButton.getAllowedWidthDecrease();
    } 
    materialButton = getNextVisibleChildButton(paramInt);
    if (materialButton == null) {
      paramInt = bool;
    } else {
      paramInt = materialButton.getAllowedWidthDecrease();
    } 
    return Math.min(j, i + paramInt);
  }
  
  private int getFirstVisibleChildIndex() {
    int i = getChildCount();
    for (byte b = 0; b < i; b++) {
      if (isChildVisible(b))
        return b; 
    } 
    return -1;
  }
  
  private int getLastVisibleChildIndex() {
    for (int i = getChildCount() - 1; i >= 0; i--) {
      if (isChildVisible(i))
        return i; 
    } 
    return -1;
  }
  
  private MaterialButton getNextVisibleChildButton(int paramInt) {
    int i = getChildCount();
    while (true) {
      int j = paramInt + 1;
      if (j < i) {
        paramInt = j;
        if (isChildVisible(j))
          return getChildButton(j); 
        continue;
      } 
      return null;
    } 
  }
  
  private StateListShapeAppearanceModel.Builder getOriginalStateListShapeBuilder(boolean paramBoolean1, boolean paramBoolean2, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: getfield groupStateListShapeAppearance : Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    //   4: astore #5
    //   6: aload #5
    //   8: ifnull -> 30
    //   11: aload #5
    //   13: astore #4
    //   15: iload_1
    //   16: ifne -> 45
    //   19: iload_2
    //   20: ifeq -> 30
    //   23: aload #5
    //   25: astore #4
    //   27: goto -> 45
    //   30: aload_0
    //   31: getfield originalChildStateListShapeAppearanceModels : Ljava/util/List;
    //   34: iload_3
    //   35: invokeinterface get : (I)Ljava/lang/Object;
    //   40: checkcast com/google/android/material/shape/StateListShapeAppearanceModel
    //   43: astore #4
    //   45: aload #4
    //   47: ifnonnull -> 75
    //   50: new com/google/android/material/shape/StateListShapeAppearanceModel$Builder
    //   53: dup
    //   54: aload_0
    //   55: getfield originalChildShapeAppearanceModels : Ljava/util/List;
    //   58: iload_3
    //   59: invokeinterface get : (I)Ljava/lang/Object;
    //   64: checkcast com/google/android/material/shape/ShapeAppearanceModel
    //   67: invokespecial <init> : (Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    //   70: astore #4
    //   72: goto -> 82
    //   75: aload #4
    //   77: invokevirtual toBuilder : ()Lcom/google/android/material/shape/StateListShapeAppearanceModel$Builder;
    //   80: astore #4
    //   82: aload #4
    //   84: areturn
  }
  
  private MaterialButton getPrevVisibleChildButton(int paramInt) {
    while (--paramInt >= 0) {
      if (isChildVisible(paramInt))
        return getChildButton(paramInt); 
      paramInt--;
    } 
    return null;
  }
  
  private boolean isChildVisible(int paramInt) {
    boolean bool;
    if (getChildAt(paramInt).getVisibility() != 8) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void recoverAllChildrenLayoutParams() {
    for (byte b = 0; b < getChildCount(); b++)
      getChildButton(b).recoverOriginalLayoutParams(); 
  }
  
  private void resetChildMargins(int paramInt) {
    if (getChildCount() != 0 && paramInt != -1) {
      LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams)getChildButton(paramInt).getLayoutParams();
      if (getOrientation() == 1) {
        layoutParams.topMargin = 0;
        layoutParams.bottomMargin = 0;
        return;
      } 
      layoutParams.setMarginEnd(0);
      layoutParams.setMarginStart(0);
      layoutParams.leftMargin = 0;
      layoutParams.rightMargin = 0;
    } 
  }
  
  private void setGeneratedIdIfNeeded(MaterialButton paramMaterialButton) {
    if (paramMaterialButton.getId() == -1)
      paramMaterialButton.setId(View.generateViewId()); 
  }
  
  private void updateChildOrder() {
    TreeMap<MaterialButton, Object> treeMap = new TreeMap<>(this.childOrderComparator);
    int i = getChildCount();
    for (byte b = 0; b < i; b++)
      treeMap.put(getChildButton(b), Integer.valueOf(b)); 
    this.childOrder = (Integer[])treeMap.values().toArray((Object[])new Integer[0]);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    if (!(paramView instanceof MaterialButton)) {
      Log.e("MButtonGroup", "Child views must be of type MaterialButton.");
      return;
    } 
    recoverAllChildrenLayoutParams();
    this.childShapesDirty = true;
    super.addView(paramView, paramInt, paramLayoutParams);
    MaterialButton materialButton = (MaterialButton)paramView;
    setGeneratedIdIfNeeded(materialButton);
    materialButton.setOnPressedChangeListenerInternal(this.pressedStateTracker);
    this.originalChildShapeAppearanceModels.add(materialButton.getShapeAppearanceModel());
    this.originalChildStateListShapeAppearanceModels.add(materialButton.getStateListShapeAppearanceModel());
    materialButton.setEnabled(isEnabled());
  }
  
  LinearLayout.LayoutParams buildLayoutParams(View paramView) {
    ViewGroup.LayoutParams layoutParams = paramView.getLayoutParams();
    return (layoutParams instanceof LinearLayout.LayoutParams) ? (LinearLayout.LayoutParams)layoutParams : new LinearLayout.LayoutParams(layoutParams.width, layoutParams.height);
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    updateChildOrder();
    super.dispatchDraw(paramCanvas);
  }
  
  public StateListSizeChange getButtonSizeChange() {
    return this.buttonSizeChange;
  }
  
  MaterialButton getChildButton(int paramInt) {
    return (MaterialButton)getChildAt(paramInt);
  }
  
  protected int getChildDrawingOrder(int paramInt1, int paramInt2) {
    Integer[] arrayOfInteger = this.childOrder;
    if (arrayOfInteger == null || paramInt2 >= arrayOfInteger.length) {
      Log.w("MButtonGroup", "Child order wasn't updated");
      return paramInt2;
    } 
    return arrayOfInteger[paramInt2].intValue();
  }
  
  public CornerSize getInnerCornerSize() {
    return this.innerCornerSize.getDefaultCornerSize();
  }
  
  public StateListCornerSize getInnerCornerSizeStateList() {
    return this.innerCornerSize;
  }
  
  public ShapeAppearanceModel getShapeAppearance() {
    ShapeAppearanceModel shapeAppearanceModel;
    StateListShapeAppearanceModel stateListShapeAppearanceModel = this.groupStateListShapeAppearance;
    if (stateListShapeAppearanceModel == null) {
      stateListShapeAppearanceModel = null;
    } else {
      shapeAppearanceModel = stateListShapeAppearanceModel.getDefaultShape(true);
    } 
    return shapeAppearanceModel;
  }
  
  public int getSpacing() {
    return this.spacing;
  }
  
  public StateListShapeAppearanceModel getStateListShapeAppearance() {
    return this.groupStateListShapeAppearance;
  }
  
  void onButtonWidthChanged(MaterialButton paramMaterialButton, int paramInt) {
    int i = indexOfChild((View)paramMaterialButton);
    if (i < 0)
      return; 
    paramMaterialButton = getPrevVisibleChildButton(i);
    MaterialButton materialButton = getNextVisibleChildButton(i);
    if (paramMaterialButton == null && materialButton == null)
      return; 
    if (paramMaterialButton == null)
      materialButton.setDisplayedWidthDecrease(paramInt); 
    if (materialButton == null)
      paramMaterialButton.setDisplayedWidthDecrease(paramInt); 
    if (paramMaterialButton != null && materialButton != null) {
      paramMaterialButton.setDisplayedWidthDecrease(paramInt / 2);
      materialButton.setDisplayedWidthDecrease((paramInt + 1) / 2);
    } 
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramBoolean) {
      recoverAllChildrenLayoutParams();
      adjustChildSizeChange();
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    updateChildShapes();
    adjustChildMarginsAndUpdateLayout();
    super.onMeasure(paramInt1, paramInt2);
  }
  
  public void onViewRemoved(View paramView) {
    super.onViewRemoved(paramView);
    if (paramView instanceof MaterialButton)
      ((MaterialButton)paramView).setOnPressedChangeListenerInternal((MaterialButton.OnPressedChangeListener)null); 
    int i = indexOfChild(paramView);
    if (i >= 0) {
      this.originalChildShapeAppearanceModels.remove(i);
      this.originalChildStateListShapeAppearanceModels.remove(i);
    } 
    this.childShapesDirty = true;
    updateChildShapes();
    recoverAllChildrenLayoutParams();
    adjustChildMarginsAndUpdateLayout();
  }
  
  public void setButtonSizeChange(StateListSizeChange paramStateListSizeChange) {
    if (this.buttonSizeChange != paramStateListSizeChange) {
      this.buttonSizeChange = paramStateListSizeChange;
      adjustChildSizeChange();
      requestLayout();
      invalidate();
    } 
  }
  
  public void setEnabled(boolean paramBoolean) {
    super.setEnabled(paramBoolean);
    for (byte b = 0; b < getChildCount(); b++)
      getChildButton(b).setEnabled(paramBoolean); 
  }
  
  public void setInnerCornerSize(CornerSize paramCornerSize) {
    this.innerCornerSize = StateListCornerSize.create(paramCornerSize);
    this.childShapesDirty = true;
    updateChildShapes();
    invalidate();
  }
  
  public void setInnerCornerSizeStateList(StateListCornerSize paramStateListCornerSize) {
    this.innerCornerSize = paramStateListCornerSize;
    this.childShapesDirty = true;
    updateChildShapes();
    invalidate();
  }
  
  public void setOrientation(int paramInt) {
    if (getOrientation() != paramInt)
      this.childShapesDirty = true; 
    super.setOrientation(paramInt);
  }
  
  public void setShapeAppearance(ShapeAppearanceModel paramShapeAppearanceModel) {
    this.groupStateListShapeAppearance = (new StateListShapeAppearanceModel.Builder(paramShapeAppearanceModel)).build();
    this.childShapesDirty = true;
    updateChildShapes();
    invalidate();
  }
  
  public void setSpacing(int paramInt) {
    this.spacing = paramInt;
    invalidate();
    requestLayout();
  }
  
  public void setStateListShapeAppearance(StateListShapeAppearanceModel paramStateListShapeAppearanceModel) {
    this.groupStateListShapeAppearance = paramStateListShapeAppearanceModel;
    this.childShapesDirty = true;
    updateChildShapes();
    invalidate();
  }
  
  void updateChildShapes() {
    if ((this.innerCornerSize == null && this.groupStateListShapeAppearance == null) || !this.childShapesDirty)
      return; 
    this.childShapesDirty = false;
    int k = getChildCount();
    int j = getFirstVisibleChildIndex();
    int i = getLastVisibleChildIndex();
    for (byte b = 0; b < k; b++) {
      MaterialButton materialButton = getChildButton(b);
      if (materialButton.getVisibility() != 8) {
        int m;
        boolean bool1;
        boolean bool2;
        if (b == j) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        if (b == i) {
          bool2 = true;
        } else {
          bool2 = false;
        } 
        StateListShapeAppearanceModel.Builder builder = getOriginalStateListShapeBuilder(bool1, bool2, b);
        if (getOrientation() == 0) {
          m = 1;
        } else {
          m = 0;
        } 
        boolean bool = ViewUtils.isLayoutRtl((View)this);
        if (m) {
          if (bool1) {
            m = 5;
          } else {
            m = 0;
          } 
          int n = m;
          if (bool2)
            n = m | 0xA; 
          m = n;
          if (bool)
            m = StateListShapeAppearanceModel.swapCornerPositionRtl(n); 
        } else {
          boolean bool3;
          if (bool1) {
            bool3 = true;
          } else {
            bool3 = false;
          } 
          m = bool3;
          if (bool2)
            m = bool3 | 0xC; 
        } 
        StateListShapeAppearanceModel stateListShapeAppearanceModel = builder.setCornerSizeOverride(this.innerCornerSize, m ^ 0xFFFFFFFF).build();
        if (stateListShapeAppearanceModel.isStateful()) {
          materialButton.setStateListShapeAppearanceModel(stateListShapeAppearanceModel);
        } else {
          materialButton.setShapeAppearanceModel(stateListShapeAppearanceModel.getDefaultShape(true));
        } 
      } 
    } 
  }
  
  private class PressedStateTracker implements MaterialButton.OnPressedChangeListener {
    final MaterialButtonGroup this$0;
    
    private PressedStateTracker() {}
    
    public void onPressedChanged(MaterialButton param1MaterialButton, boolean param1Boolean) {
      MaterialButtonGroup.this.invalidate();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\button\MaterialButtonGroup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */