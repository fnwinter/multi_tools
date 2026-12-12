package com.google.android.material.textfield;

import android.accessibilityservice.AccessibilityServiceInfo;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityManager;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ListAdapter;
import android.widget.TextView;
import androidx.appcompat.R;
import androidx.appcompat.widget.AppCompatAutoCompleteTextView;
import androidx.appcompat.widget.ListPopupWindow;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.ManufacturerUtils;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.resources.MaterialResources;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;
import java.util.List;

public class MaterialAutoCompleteTextView extends AppCompatAutoCompleteTextView {
  private static final int MAX_ITEMS_MEASURED = 15;
  
  private static final String SWITCH_ACCESS_ACTIVITY_NAME = "SwitchAccess";
  
  private final AccessibilityManager accessibilityManager;
  
  private ColorStateList dropDownBackgroundTint;
  
  private final ListPopupWindow modalListPopup;
  
  private final float popupElevation;
  
  private final int simpleItemLayout;
  
  private int simpleItemSelectedColor;
  
  private ColorStateList simpleItemSelectedRippleColor;
  
  private final Rect tempRect = new Rect();
  
  public MaterialAutoCompleteTextView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialAutoCompleteTextView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.autoCompleteTextViewStyle);
  }
  
  public MaterialAutoCompleteTextView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, 0), paramAttributeSet, paramInt);
    Context context = getContext();
    TypedArray typedArray = ThemeEnforcement.obtainStyledAttributes(context, paramAttributeSet, R.styleable.MaterialAutoCompleteTextView, paramInt, R.style.Widget_AppCompat_AutoCompleteTextView, new int[0]);
    if (typedArray.hasValue(R.styleable.MaterialAutoCompleteTextView_android_inputType) && typedArray.getInt(R.styleable.MaterialAutoCompleteTextView_android_inputType, 0) == 0)
      setKeyListener(null); 
    this.simpleItemLayout = typedArray.getResourceId(R.styleable.MaterialAutoCompleteTextView_simpleItemLayout, R.layout.mtrl_auto_complete_simple_item);
    this.popupElevation = typedArray.getDimensionPixelOffset(R.styleable.MaterialAutoCompleteTextView_android_popupElevation, R.dimen.mtrl_exposed_dropdown_menu_popup_elevation);
    if (typedArray.hasValue(R.styleable.MaterialAutoCompleteTextView_dropDownBackgroundTint))
      this.dropDownBackgroundTint = ColorStateList.valueOf(typedArray.getColor(R.styleable.MaterialAutoCompleteTextView_dropDownBackgroundTint, 0)); 
    this.simpleItemSelectedColor = typedArray.getColor(R.styleable.MaterialAutoCompleteTextView_simpleItemSelectedColor, 0);
    this.simpleItemSelectedRippleColor = MaterialResources.getColorStateList(context, typedArray, R.styleable.MaterialAutoCompleteTextView_simpleItemSelectedRippleColor);
    this.accessibilityManager = (AccessibilityManager)context.getSystemService("accessibility");
    ListPopupWindow listPopupWindow = new ListPopupWindow(context);
    this.modalListPopup = listPopupWindow;
    listPopupWindow.setModal(true);
    listPopupWindow.setAnchorView((View)this);
    listPopupWindow.setInputMethodMode(2);
    listPopupWindow.setAdapter(getAdapter());
    listPopupWindow.setOnItemClickListener(new AdapterView.OnItemClickListener() {
          final MaterialAutoCompleteTextView this$0;
          
          public void onItemClick(AdapterView<?> param1AdapterView, View param1View, int param1Int, long param1Long) {
            // Byte code:
            //   0: aload_0
            //   1: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   4: astore_1
            //   5: iload_3
            //   6: ifge -> 20
            //   9: aload_1
            //   10: invokestatic access$000 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
            //   13: invokevirtual getSelectedItem : ()Ljava/lang/Object;
            //   16: astore_1
            //   17: goto -> 31
            //   20: aload_1
            //   21: invokevirtual getAdapter : ()Landroid/widget/ListAdapter;
            //   24: iload_3
            //   25: invokeinterface getItem : (I)Ljava/lang/Object;
            //   30: astore_1
            //   31: aload_0
            //   32: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   35: astore #7
            //   37: aload #7
            //   39: aload #7
            //   41: aload_1
            //   42: invokestatic access$100 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;Ljava/lang/Object;)Ljava/lang/CharSequence;
            //   45: iconst_0
            //   46: invokevirtual setText : (Ljava/lang/CharSequence;Z)V
            //   49: aload_0
            //   50: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   53: invokevirtual getOnItemClickListener : ()Landroid/widget/AdapterView$OnItemClickListener;
            //   56: astore_1
            //   57: aload_1
            //   58: ifnull -> 128
            //   61: aload_2
            //   62: ifnull -> 72
            //   65: iload_3
            //   66: istore #6
            //   68: iload_3
            //   69: ifge -> 107
            //   72: aload_0
            //   73: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   76: invokestatic access$000 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
            //   79: invokevirtual getSelectedView : ()Landroid/view/View;
            //   82: astore_2
            //   83: aload_0
            //   84: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   87: invokestatic access$000 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
            //   90: invokevirtual getSelectedItemPosition : ()I
            //   93: istore #6
            //   95: aload_0
            //   96: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   99: invokestatic access$000 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
            //   102: invokevirtual getSelectedItemId : ()J
            //   105: lstore #4
            //   107: aload_1
            //   108: aload_0
            //   109: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   112: invokestatic access$000 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
            //   115: invokevirtual getListView : ()Landroid/widget/ListView;
            //   118: aload_2
            //   119: iload #6
            //   121: lload #4
            //   123: invokeinterface onItemClick : (Landroid/widget/AdapterView;Landroid/view/View;IJ)V
            //   128: aload_0
            //   129: getfield this$0 : Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
            //   132: invokestatic access$000 : (Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
            //   135: invokevirtual dismiss : ()V
            //   138: return
          }
        });
    if (typedArray.hasValue(R.styleable.MaterialAutoCompleteTextView_simpleItems))
      setSimpleItems(typedArray.getResourceId(R.styleable.MaterialAutoCompleteTextView_simpleItems, 0)); 
    typedArray.recycle();
  }
  
  private TextInputLayout findTextInputLayoutAncestor() {
    for (ViewParent viewParent = getParent(); viewParent != null; viewParent = viewParent.getParent()) {
      if (viewParent instanceof TextInputLayout)
        return (TextInputLayout)viewParent; 
    } 
    return null;
  }
  
  private boolean isPopupRequired() {
    return (isTouchExplorationEnabled() || isSwitchAccessEnabled());
  }
  
  private boolean isSwitchAccessEnabled() {
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    if (accessibilityManager != null && accessibilityManager.isEnabled()) {
      List list = this.accessibilityManager.getEnabledAccessibilityServiceList(16);
      if (list != null)
        for (AccessibilityServiceInfo accessibilityServiceInfo : list) {
          if (accessibilityServiceInfo.getSettingsActivityName() != null && accessibilityServiceInfo.getSettingsActivityName().contains("SwitchAccess"))
            return true; 
        }  
    } 
    return false;
  }
  
  private boolean isTouchExplorationEnabled() {
    boolean bool;
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    if (accessibilityManager != null && accessibilityManager.isTouchExplorationEnabled()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private int measureContentWidth() {
    ListAdapter listAdapter = getAdapter();
    TextInputLayout textInputLayout = findTextInputLayoutAncestor();
    int k = 0;
    if (listAdapter == null || textInputLayout == null)
      return 0; 
    int n = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 0);
    int m = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 0);
    int i = Math.max(0, this.modalListPopup.getSelectedItemPosition());
    int i1 = Math.min(listAdapter.getCount(), i + 15);
    int j = Math.max(0, i1 - 15);
    View view = null;
    i = 0;
    while (j < i1) {
      int i3 = listAdapter.getItemViewType(j);
      int i2 = k;
      if (i3 != k) {
        view = null;
        i2 = i3;
      } 
      view = listAdapter.getView(j, view, (ViewGroup)textInputLayout);
      if (view.getLayoutParams() == null)
        view.setLayoutParams(new ViewGroup.LayoutParams(-2, -2)); 
      view.measure(n, m);
      i = Math.max(i, view.getMeasuredWidth());
      j++;
      k = i2;
    } 
    Drawable drawable = this.modalListPopup.getBackground();
    j = i;
    if (drawable != null) {
      drawable.getPadding(this.tempRect);
      j = i + this.tempRect.left + this.tempRect.right;
    } 
    return j + textInputLayout.getEndIconView().getMeasuredWidth();
  }
  
  private void onInputTypeChanged() {
    TextInputLayout textInputLayout = findTextInputLayoutAncestor();
    if (textInputLayout != null)
      textInputLayout.updateEditTextBoxBackgroundIfNeeded(); 
  }
  
  public void dismissDropDown() {
    if (isPopupRequired()) {
      this.modalListPopup.dismiss();
    } else {
      super.dismissDropDown();
    } 
  }
  
  public ColorStateList getDropDownBackgroundTintList() {
    return this.dropDownBackgroundTint;
  }
  
  public CharSequence getHint() {
    TextInputLayout textInputLayout = findTextInputLayoutAncestor();
    return (textInputLayout != null && textInputLayout.isProvidingHint()) ? textInputLayout.getHint() : super.getHint();
  }
  
  public float getPopupElevation() {
    return this.popupElevation;
  }
  
  public int getSimpleItemSelectedColor() {
    return this.simpleItemSelectedColor;
  }
  
  public ColorStateList getSimpleItemSelectedRippleColor() {
    return this.simpleItemSelectedRippleColor;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    TextInputLayout textInputLayout = findTextInputLayoutAncestor();
    if (textInputLayout != null && textInputLayout.isProvidingHint() && super.getHint() == null && ManufacturerUtils.isMeizuDevice())
      setHint(""); 
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    this.modalListPopup.dismiss();
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    if (View.MeasureSpec.getMode(paramInt1) == Integer.MIN_VALUE)
      setMeasuredDimension(Math.min(Math.max(getMeasuredWidth(), measureContentWidth()), View.MeasureSpec.getSize(paramInt1)), getMeasuredHeight()); 
  }
  
  public void onWindowFocusChanged(boolean paramBoolean) {
    if (isPopupRequired())
      return; 
    super.onWindowFocusChanged(paramBoolean);
  }
  
  public <T extends ListAdapter & android.widget.Filterable> void setAdapter(T paramT) {
    super.setAdapter((ListAdapter)paramT);
    this.modalListPopup.setAdapter(getAdapter());
  }
  
  public void setDropDownBackgroundDrawable(Drawable paramDrawable) {
    super.setDropDownBackgroundDrawable(paramDrawable);
    ListPopupWindow listPopupWindow = this.modalListPopup;
    if (listPopupWindow != null)
      listPopupWindow.setBackgroundDrawable(paramDrawable); 
  }
  
  public void setDropDownBackgroundTint(int paramInt) {
    setDropDownBackgroundTintList(ColorStateList.valueOf(paramInt));
  }
  
  public void setDropDownBackgroundTintList(ColorStateList paramColorStateList) {
    this.dropDownBackgroundTint = paramColorStateList;
    Drawable drawable = getDropDownBackground();
    if (drawable instanceof MaterialShapeDrawable)
      ((MaterialShapeDrawable)drawable).setFillColor(this.dropDownBackgroundTint); 
  }
  
  public void setOnItemSelectedListener(AdapterView.OnItemSelectedListener paramOnItemSelectedListener) {
    super.setOnItemSelectedListener(paramOnItemSelectedListener);
    this.modalListPopup.setOnItemSelectedListener(getOnItemSelectedListener());
  }
  
  public void setRawInputType(int paramInt) {
    super.setRawInputType(paramInt);
    onInputTypeChanged();
  }
  
  public void setSimpleItemSelectedColor(int paramInt) {
    this.simpleItemSelectedColor = paramInt;
    if (getAdapter() instanceof MaterialArrayAdapter)
      ((MaterialArrayAdapter)getAdapter()).updateSelectedItemColorStateList(); 
  }
  
  public void setSimpleItemSelectedRippleColor(ColorStateList paramColorStateList) {
    this.simpleItemSelectedRippleColor = paramColorStateList;
    if (getAdapter() instanceof MaterialArrayAdapter)
      ((MaterialArrayAdapter)getAdapter()).updateSelectedItemColorStateList(); 
  }
  
  public void setSimpleItems(int paramInt) {
    setSimpleItems(getResources().getStringArray(paramInt));
  }
  
  public void setSimpleItems(String[] paramArrayOfString) {
    setAdapter((ListAdapter)new MaterialArrayAdapter(getContext(), this.simpleItemLayout, paramArrayOfString));
  }
  
  public void showDropDown() {
    if (isPopupRequired()) {
      this.modalListPopup.show();
    } else {
      super.showDropDown();
    } 
  }
  
  private class MaterialArrayAdapter<T> extends ArrayAdapter<String> {
    private ColorStateList pressedRippleColor;
    
    private ColorStateList selectedItemRippleOverlaidColor;
    
    final MaterialAutoCompleteTextView this$0;
    
    MaterialArrayAdapter(Context param1Context, int param1Int, String[] param1ArrayOfString) {
      super(param1Context, param1Int, (Object[])param1ArrayOfString);
      updateSelectedItemColorStateList();
    }
    
    private ColorStateList createItemSelectedColorStateList() {
      if (!hasSelectedColor() || !hasSelectedRippleColor())
        return null; 
      int[] arrayOfInt1 = new int[2];
      arrayOfInt1[0] = 16843623;
      arrayOfInt1[1] = -16842919;
      int[] arrayOfInt2 = new int[2];
      arrayOfInt2[0] = 16842913;
      arrayOfInt2[1] = -16842919;
      int i = MaterialAutoCompleteTextView.this.simpleItemSelectedRippleColor.getColorForState(arrayOfInt2, 0);
      int j = MaterialAutoCompleteTextView.this.simpleItemSelectedRippleColor.getColorForState(arrayOfInt1, 0);
      i = MaterialColors.layer(MaterialAutoCompleteTextView.this.simpleItemSelectedColor, i);
      int k = MaterialColors.layer(MaterialAutoCompleteTextView.this.simpleItemSelectedColor, j);
      j = MaterialAutoCompleteTextView.this.simpleItemSelectedColor;
      return new ColorStateList(new int[][] { arrayOfInt2, arrayOfInt1, {} }, new int[] { i, k, j });
    }
    
    private Drawable getSelectedItemDrawable() {
      if (!hasSelectedColor())
        return null; 
      ColorDrawable colorDrawable = new ColorDrawable(MaterialAutoCompleteTextView.this.simpleItemSelectedColor);
      if (this.pressedRippleColor != null) {
        colorDrawable.setTintList(this.selectedItemRippleOverlaidColor);
        return (Drawable)new RippleDrawable(this.pressedRippleColor, (Drawable)colorDrawable, null);
      } 
      return (Drawable)colorDrawable;
    }
    
    private boolean hasSelectedColor() {
      boolean bool;
      if (MaterialAutoCompleteTextView.this.simpleItemSelectedColor != 0) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private boolean hasSelectedRippleColor() {
      boolean bool;
      if (MaterialAutoCompleteTextView.this.simpleItemSelectedRippleColor != null) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    private ColorStateList sanitizeDropdownItemSelectedRippleColor() {
      if (!hasSelectedRippleColor())
        return null; 
      int[] arrayOfInt = new int[1];
      arrayOfInt[0] = 16842919;
      int i = MaterialAutoCompleteTextView.this.simpleItemSelectedRippleColor.getColorForState(arrayOfInt, 0);
      return new ColorStateList(new int[][] { arrayOfInt, {} }, new int[] { i, 0 });
    }
    
    public View getView(int param1Int, View param1View, ViewGroup param1ViewGroup) {
      View view = super.getView(param1Int, param1View, param1ViewGroup);
      if (view instanceof TextView) {
        TextView textView = (TextView)view;
        if (MaterialAutoCompleteTextView.this.getText().toString().contentEquals(textView.getText())) {
          Drawable drawable = getSelectedItemDrawable();
        } else {
          param1View = null;
        } 
        textView.setBackground((Drawable)param1View);
      } 
      return view;
    }
    
    void updateSelectedItemColorStateList() {
      this.pressedRippleColor = sanitizeDropdownItemSelectedRippleColor();
      this.selectedItemRippleOverlaidColor = createItemSelectedColorStateList();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\MaterialAutoCompleteTextView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */