package com.google.android.material.chip;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.internal.CheckableGroup;
import com.google.android.material.internal.FlowLayout;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.List;
import java.util.Set;

public class ChipGroup extends FlowLayout {
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_ChipGroup;
  
  private final CheckableGroup<Chip> checkableGroup;
  
  private int chipSpacingHorizontal;
  
  private int chipSpacingVertical;
  
  private final int defaultCheckedId;
  
  private OnCheckedStateChangeListener onCheckedStateChangeListener;
  
  private final PassThroughHierarchyChangeListener passThroughListener;
  
  public ChipGroup(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public ChipGroup(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.chipGroupStyle);
  }
  
  public ChipGroup(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    CheckableGroup<Chip> checkableGroup = new CheckableGroup();
    this.checkableGroup = checkableGroup;
    PassThroughHierarchyChangeListener passThroughHierarchyChangeListener = new PassThroughHierarchyChangeListener();
    this.passThroughListener = passThroughHierarchyChangeListener;
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(getContext(), paramAttributeSet, R.styleable.ChipGroup, paramInt, i, new int[0]);
    paramInt = typedArray.getDimensionPixelOffset(R.styleable.ChipGroup_chipSpacing, 0);
    setChipSpacingHorizontal(typedArray.getDimensionPixelOffset(R.styleable.ChipGroup_chipSpacingHorizontal, paramInt));
    setChipSpacingVertical(typedArray.getDimensionPixelOffset(R.styleable.ChipGroup_chipSpacingVertical, paramInt));
    setSingleLine(typedArray.getBoolean(R.styleable.ChipGroup_singleLine, false));
    setSingleSelection(typedArray.getBoolean(R.styleable.ChipGroup_singleSelection, false));
    setSelectionRequired(typedArray.getBoolean(R.styleable.ChipGroup_selectionRequired, false));
    this.defaultCheckedId = typedArray.getResourceId(R.styleable.ChipGroup_checkedChip, -1);
    typedArray.recycle();
    checkableGroup.setOnCheckedStateChangeListener(new CheckableGroup.OnCheckedStateChangeListener() {
          final ChipGroup this$0;
          
          public void onCheckedStateChanged(Set<Integer> param1Set) {
            if (ChipGroup.this.onCheckedStateChangeListener != null) {
              ChipGroup.OnCheckedStateChangeListener onCheckedStateChangeListener = ChipGroup.this.onCheckedStateChangeListener;
              ChipGroup chipGroup = ChipGroup.this;
              onCheckedStateChangeListener.onCheckedChanged(chipGroup, chipGroup.checkableGroup.getCheckedIdsSortedByChildOrder((ViewGroup)ChipGroup.this));
            } 
          }
        });
    super.setOnHierarchyChangeListener(passThroughHierarchyChangeListener);
    setImportantForAccessibility(1);
  }
  
  private int getVisibleChipCount() {
    byte b = 0;
    int i;
    for (i = 0; b < getChildCount(); i = j) {
      int j = i;
      if (getChildAt(b) instanceof Chip) {
        j = i;
        if (isChildVisible(b))
          j = i + 1; 
      } 
      b++;
    } 
    return i;
  }
  
  private boolean isChildVisible(int paramInt) {
    boolean bool;
    if (getChildAt(paramInt).getVisibility() == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void check(int paramInt) {
    this.checkableGroup.check(paramInt);
  }
  
  protected boolean checkLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    boolean bool;
    if (super.checkLayoutParams(paramLayoutParams) && paramLayoutParams instanceof LayoutParams) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void clearCheck() {
    this.checkableGroup.clearCheck();
  }
  
  protected ViewGroup.LayoutParams generateDefaultLayoutParams() {
    return (ViewGroup.LayoutParams)new LayoutParams(-2, -2);
  }
  
  public ViewGroup.LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    return (ViewGroup.LayoutParams)new LayoutParams(getContext(), paramAttributeSet);
  }
  
  protected ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams paramLayoutParams) {
    return (ViewGroup.LayoutParams)new LayoutParams(paramLayoutParams);
  }
  
  public int getCheckedChipId() {
    return this.checkableGroup.getSingleCheckedId();
  }
  
  public List<Integer> getCheckedChipIds() {
    return this.checkableGroup.getCheckedIdsSortedByChildOrder((ViewGroup)this);
  }
  
  public int getChipSpacingHorizontal() {
    return this.chipSpacingHorizontal;
  }
  
  public int getChipSpacingVertical() {
    return this.chipSpacingVertical;
  }
  
  int getIndexOfChip(View paramView) {
    if (!(paramView instanceof Chip))
      return -1; 
    byte b = 0;
    for (int i = 0; b < getChildCount(); i = j) {
      View view = getChildAt(b);
      int j = i;
      if (view instanceof Chip) {
        j = i;
        if (isChildVisible(b)) {
          if ((Chip)view == paramView)
            return i; 
          j = i + 1;
        } 
      } 
      b++;
    } 
    return -1;
  }
  
  public boolean isSelectionRequired() {
    return this.checkableGroup.isSelectionRequired();
  }
  
  public boolean isSingleLine() {
    return super.isSingleLine();
  }
  
  public boolean isSingleSelection() {
    return this.checkableGroup.isSingleSelection();
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    int i = this.defaultCheckedId;
    if (i != -1)
      this.checkableGroup.check(i); 
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    byte b;
    byte b1;
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    AccessibilityNodeInfoCompat accessibilityNodeInfoCompat = AccessibilityNodeInfoCompat.wrap(paramAccessibilityNodeInfo);
    if (isSingleLine()) {
      b = getVisibleChipCount();
    } else {
      b = -1;
    } 
    int i = getRowCount();
    if (isSingleSelection()) {
      b1 = 1;
    } else {
      b1 = 2;
    } 
    accessibilityNodeInfoCompat.setCollectionInfo(AccessibilityNodeInfoCompat.CollectionInfoCompat.obtain(i, b, false, b1));
  }
  
  public void setChipSpacing(int paramInt) {
    setChipSpacingHorizontal(paramInt);
    setChipSpacingVertical(paramInt);
  }
  
  public void setChipSpacingHorizontal(int paramInt) {
    if (this.chipSpacingHorizontal != paramInt) {
      this.chipSpacingHorizontal = paramInt;
      setItemSpacing(paramInt);
      requestLayout();
    } 
  }
  
  public void setChipSpacingHorizontalResource(int paramInt) {
    setChipSpacingHorizontal(getResources().getDimensionPixelOffset(paramInt));
  }
  
  public void setChipSpacingResource(int paramInt) {
    setChipSpacing(getResources().getDimensionPixelOffset(paramInt));
  }
  
  public void setChipSpacingVertical(int paramInt) {
    if (this.chipSpacingVertical != paramInt) {
      this.chipSpacingVertical = paramInt;
      setLineSpacing(paramInt);
      requestLayout();
    } 
  }
  
  public void setChipSpacingVerticalResource(int paramInt) {
    setChipSpacingVertical(getResources().getDimensionPixelOffset(paramInt));
  }
  
  @Deprecated
  public void setDividerDrawableHorizontal(Drawable paramDrawable) {
    throw new UnsupportedOperationException("Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing.");
  }
  
  @Deprecated
  public void setDividerDrawableVertical(Drawable paramDrawable) {
    throw new UnsupportedOperationException("Changing divider drawables have no effect. ChipGroup do not use divider drawables as spacing.");
  }
  
  @Deprecated
  public void setFlexWrap(int paramInt) {
    throw new UnsupportedOperationException("Changing flex wrap not allowed. ChipGroup exposes a singleLine attribute instead.");
  }
  
  @Deprecated
  public void setOnCheckedChangeListener(final OnCheckedChangeListener listener) {
    if (listener == null) {
      setOnCheckedStateChangeListener((OnCheckedStateChangeListener)null);
      return;
    } 
    setOnCheckedStateChangeListener(new OnCheckedStateChangeListener() {
          final ChipGroup this$0;
          
          final ChipGroup.OnCheckedChangeListener val$listener;
          
          public void onCheckedChanged(ChipGroup param1ChipGroup, List<Integer> param1List) {
            if (!ChipGroup.this.checkableGroup.isSingleSelection())
              return; 
            listener.onCheckedChanged(param1ChipGroup, ChipGroup.this.getCheckedChipId());
          }
        });
  }
  
  public void setOnCheckedStateChangeListener(OnCheckedStateChangeListener paramOnCheckedStateChangeListener) {
    this.onCheckedStateChangeListener = paramOnCheckedStateChangeListener;
  }
  
  public void setOnHierarchyChangeListener(ViewGroup.OnHierarchyChangeListener paramOnHierarchyChangeListener) {
    PassThroughHierarchyChangeListener.access$302(this.passThroughListener, paramOnHierarchyChangeListener);
  }
  
  public void setSelectionRequired(boolean paramBoolean) {
    this.checkableGroup.setSelectionRequired(paramBoolean);
  }
  
  @Deprecated
  public void setShowDividerHorizontal(int paramInt) {
    throw new UnsupportedOperationException("Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing.");
  }
  
  @Deprecated
  public void setShowDividerVertical(int paramInt) {
    throw new UnsupportedOperationException("Changing divider modes has no effect. ChipGroup do not use divider drawables as spacing.");
  }
  
  public void setSingleLine(int paramInt) {
    setSingleLine(getResources().getBoolean(paramInt));
  }
  
  public void setSingleLine(boolean paramBoolean) {
    super.setSingleLine(paramBoolean);
  }
  
  public void setSingleSelection(int paramInt) {
    setSingleSelection(getResources().getBoolean(paramInt));
  }
  
  public void setSingleSelection(boolean paramBoolean) {
    this.checkableGroup.setSingleSelection(paramBoolean);
  }
  
  public static class LayoutParams extends ViewGroup.MarginLayoutParams {
    public LayoutParams(int param1Int1, int param1Int2) {
      super(param1Int1, param1Int2);
    }
    
    public LayoutParams(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
    }
    
    public LayoutParams(ViewGroup.LayoutParams param1LayoutParams) {
      super(param1LayoutParams);
    }
    
    public LayoutParams(ViewGroup.MarginLayoutParams param1MarginLayoutParams) {
      super(param1MarginLayoutParams);
    }
  }
  
  @Deprecated
  public static interface OnCheckedChangeListener {
    void onCheckedChanged(ChipGroup param1ChipGroup, int param1Int);
  }
  
  public static interface OnCheckedStateChangeListener {
    void onCheckedChanged(ChipGroup param1ChipGroup, List<Integer> param1List);
  }
  
  private class PassThroughHierarchyChangeListener implements ViewGroup.OnHierarchyChangeListener {
    private ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener;
    
    final ChipGroup this$0;
    
    private PassThroughHierarchyChangeListener() {}
    
    public void onChildViewAdded(View param1View1, View param1View2) {
      if (param1View1 == ChipGroup.this && param1View2 instanceof Chip) {
        if (param1View2.getId() == -1)
          param1View2.setId(View.generateViewId()); 
        ChipGroup.this.checkableGroup.addCheckable((Chip)param1View2);
      } 
      ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener = this.onHierarchyChangeListener;
      if (onHierarchyChangeListener != null)
        onHierarchyChangeListener.onChildViewAdded(param1View1, param1View2); 
    }
    
    public void onChildViewRemoved(View param1View1, View param1View2) {
      ChipGroup chipGroup = ChipGroup.this;
      if (param1View1 == chipGroup && param1View2 instanceof Chip)
        chipGroup.checkableGroup.removeCheckable((Chip)param1View2); 
      ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener = this.onHierarchyChangeListener;
      if (onHierarchyChangeListener != null)
        onHierarchyChangeListener.onChildViewRemoved(param1View1, param1View2); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\chip\ChipGroup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */