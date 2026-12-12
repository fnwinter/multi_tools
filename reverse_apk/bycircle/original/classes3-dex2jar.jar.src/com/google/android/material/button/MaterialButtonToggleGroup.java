package com.google.android.material.button;

import android.content.Context;
import android.content.res.TypedArray;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.RadioButton;
import android.widget.ToggleButton;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.shape.AbsoluteCornerSize;
import com.google.android.material.shape.CornerSize;
import com.google.android.material.shape.StateListCornerSize;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public class MaterialButtonToggleGroup extends MaterialButtonGroup {
  private static final int DEF_STYLE_RES = R.style.Widget_MaterialComponents_MaterialButtonToggleGroup;
  
  private static final String LOG_TAG = "MButtonToggleGroup";
  
  private Set<Integer> checkedIds = new HashSet<>();
  
  private final int defaultCheckId;
  
  private final LinkedHashSet<OnButtonCheckedListener> onButtonCheckedListeners = new LinkedHashSet<>();
  
  private boolean selectionRequired;
  
  private boolean singleSelection;
  
  private boolean skipCheckedStateTracker = false;
  
  public MaterialButtonToggleGroup(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialButtonToggleGroup(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialButtonToggleGroupStyle);
  }
  
  public MaterialButtonToggleGroup(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, i), paramAttributeSet, paramInt);
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(getContext(), paramAttributeSet, R.styleable.MaterialButtonToggleGroup, paramInt, i, new int[0]);
    setSingleSelection(typedArray.getBoolean(R.styleable.MaterialButtonToggleGroup_singleSelection, false));
    this.defaultCheckId = typedArray.getResourceId(R.styleable.MaterialButtonToggleGroup_checkedButton, -1);
    this.selectionRequired = typedArray.getBoolean(R.styleable.MaterialButtonToggleGroup_selectionRequired, false);
    if (this.innerCornerSize == null)
      this.innerCornerSize = StateListCornerSize.create((CornerSize)new AbsoluteCornerSize(0.0F)); 
    setEnabled(typedArray.getBoolean(R.styleable.MaterialButtonToggleGroup_android_enabled, true));
    typedArray.recycle();
    setImportantForAccessibility(1);
  }
  
  private void checkInternal(int paramInt, boolean paramBoolean) {
    if (paramInt == -1) {
      Log.e("MButtonToggleGroup", "Button ID is not valid: " + paramInt);
      return;
    } 
    HashSet<Integer> hashSet = new HashSet<>(this.checkedIds);
    if (paramBoolean && !hashSet.contains(Integer.valueOf(paramInt))) {
      if (this.singleSelection && !hashSet.isEmpty())
        hashSet.clear(); 
      hashSet.add(Integer.valueOf(paramInt));
    } else if (!paramBoolean && hashSet.contains(Integer.valueOf(paramInt))) {
      if (!this.selectionRequired || hashSet.size() > 1)
        hashSet.remove(Integer.valueOf(paramInt)); 
    } else {
      return;
    } 
    updateCheckedIds(hashSet);
  }
  
  private void dispatchOnButtonChecked(int paramInt, boolean paramBoolean) {
    Iterator<OnButtonCheckedListener> iterator = this.onButtonCheckedListeners.iterator();
    while (iterator.hasNext())
      ((OnButtonCheckedListener)iterator.next()).onButtonChecked(this, paramInt, paramBoolean); 
  }
  
  private String getChildrenA11yClassName() {
    Class<ToggleButton> clazz;
    if (this.singleSelection) {
      Class<RadioButton> clazz1 = RadioButton.class;
    } else {
      clazz = ToggleButton.class;
    } 
    return clazz.getName();
  }
  
  private int getIndexWithinVisibleButtons(View paramView) {
    if (!(paramView instanceof MaterialButton))
      return -1; 
    byte b = 0;
    for (int i = 0; b < getChildCount(); i = j) {
      if (getChildAt(b) == paramView)
        return i; 
      int j = i;
      if (getChildAt(b) instanceof MaterialButton) {
        j = i;
        if (isChildVisible(b))
          j = i + 1; 
      } 
      b++;
    } 
    return -1;
  }
  
  private int getVisibleButtonCount() {
    byte b = 0;
    int i;
    for (i = 0; b < getChildCount(); i = j) {
      int j = i;
      if (getChildAt(b) instanceof MaterialButton) {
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
    if (getChildAt(paramInt).getVisibility() != 8) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void setCheckedStateForView(int paramInt, boolean paramBoolean) {
    View view = findViewById(paramInt);
    if (view instanceof MaterialButton) {
      this.skipCheckedStateTracker = true;
      ((MaterialButton)view).setChecked(paramBoolean);
      this.skipCheckedStateTracker = false;
    } 
  }
  
  private void setupButtonChild(MaterialButton paramMaterialButton) {
    paramMaterialButton.setMaxLines(1);
    paramMaterialButton.setEllipsize(TextUtils.TruncateAt.END);
    paramMaterialButton.setCheckable(true);
    paramMaterialButton.setA11yClassName(getChildrenA11yClassName());
  }
  
  private void updateCheckedIds(Set<Integer> paramSet) {
    Set<Integer> set = this.checkedIds;
    this.checkedIds = new HashSet<>(paramSet);
    for (byte b = 0; b < getChildCount(); b++) {
      int i = getChildButton(b).getId();
      setCheckedStateForView(i, paramSet.contains(Integer.valueOf(i)));
      if (set.contains(Integer.valueOf(i)) != paramSet.contains(Integer.valueOf(i)))
        dispatchOnButtonChecked(i, paramSet.contains(Integer.valueOf(i))); 
    } 
    invalidate();
  }
  
  private void updateChildrenA11yClassName() {
    String str = getChildrenA11yClassName();
    for (byte b = 0; b < getChildCount(); b++)
      getChildButton(b).setA11yClassName(str); 
  }
  
  public void addOnButtonCheckedListener(OnButtonCheckedListener paramOnButtonCheckedListener) {
    this.onButtonCheckedListeners.add(paramOnButtonCheckedListener);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    if (!(paramView instanceof MaterialButton)) {
      Log.e("MButtonToggleGroup", "Child views must be of type MaterialButton.");
      return;
    } 
    super.addView(paramView, paramInt, paramLayoutParams);
    MaterialButton materialButton = (MaterialButton)paramView;
    setupButtonChild(materialButton);
    checkInternal(materialButton.getId(), materialButton.isChecked());
    ViewCompat.setAccessibilityDelegate((View)materialButton, new AccessibilityDelegateCompat() {
          final MaterialButtonToggleGroup this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            param1AccessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(0, 1, MaterialButtonToggleGroup.this.getIndexWithinVisibleButtons(param1View), 1, false, ((MaterialButton)param1View).isChecked()));
          }
        });
  }
  
  public void check(int paramInt) {
    checkInternal(paramInt, true);
  }
  
  public void clearChecked() {
    updateCheckedIds(new HashSet<>());
  }
  
  public void clearOnButtonCheckedListeners() {
    this.onButtonCheckedListeners.clear();
  }
  
  public int getCheckedButtonId() {
    byte b;
    if (this.singleSelection && !this.checkedIds.isEmpty()) {
      b = ((Integer)this.checkedIds.iterator().next()).intValue();
    } else {
      b = -1;
    } 
    return b;
  }
  
  public List<Integer> getCheckedButtonIds() {
    ArrayList<Integer> arrayList = new ArrayList();
    for (byte b = 0; b < getChildCount(); b++) {
      int i = getChildButton(b).getId();
      if (this.checkedIds.contains(Integer.valueOf(i)))
        arrayList.add(Integer.valueOf(i)); 
    } 
    return arrayList;
  }
  
  public boolean isSelectionRequired() {
    return this.selectionRequired;
  }
  
  public boolean isSingleSelection() {
    return this.singleSelection;
  }
  
  void onButtonCheckedStateChanged(MaterialButton paramMaterialButton, boolean paramBoolean) {
    if (this.skipCheckedStateTracker)
      return; 
    checkInternal(paramMaterialButton.getId(), paramBoolean);
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    int i = this.defaultCheckId;
    if (i != -1)
      updateCheckedIds(Collections.singleton(Integer.valueOf(i))); 
  }
  
  public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo paramAccessibilityNodeInfo) {
    byte b;
    super.onInitializeAccessibilityNodeInfo(paramAccessibilityNodeInfo);
    AccessibilityNodeInfoCompat accessibilityNodeInfoCompat = AccessibilityNodeInfoCompat.wrap(paramAccessibilityNodeInfo);
    int i = getVisibleButtonCount();
    if (isSingleSelection()) {
      b = 1;
    } else {
      b = 2;
    } 
    accessibilityNodeInfoCompat.setCollectionInfo(AccessibilityNodeInfoCompat.CollectionInfoCompat.obtain(1, i, false, b));
  }
  
  public void removeOnButtonCheckedListener(OnButtonCheckedListener paramOnButtonCheckedListener) {
    this.onButtonCheckedListeners.remove(paramOnButtonCheckedListener);
  }
  
  public void setSelectionRequired(boolean paramBoolean) {
    this.selectionRequired = paramBoolean;
  }
  
  public void setSingleSelection(int paramInt) {
    setSingleSelection(getResources().getBoolean(paramInt));
  }
  
  public void setSingleSelection(boolean paramBoolean) {
    if (this.singleSelection != paramBoolean) {
      this.singleSelection = paramBoolean;
      clearChecked();
    } 
    updateChildrenA11yClassName();
  }
  
  public void uncheck(int paramInt) {
    checkInternal(paramInt, false);
  }
  
  public static interface OnButtonCheckedListener {
    void onButtonChecked(MaterialButtonToggleGroup param1MaterialButtonToggleGroup, int param1Int, boolean param1Boolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\button\MaterialButtonToggleGroup.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */