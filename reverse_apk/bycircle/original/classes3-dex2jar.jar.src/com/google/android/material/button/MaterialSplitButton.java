package com.google.android.material.button;

import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import com.google.android.material.R;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class MaterialSplitButton extends MaterialButtonGroup {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_MaterialSplitButton;
  
  private static final int REQUIRED_BUTTON_COUNT = 2;
  
  public MaterialSplitButton(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public MaterialSplitButton(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.materialSplitButtonStyle);
  }
  
  public MaterialSplitButton(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES), paramAttributeSet, paramInt);
  }
  
  public void addView(View paramView, int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    if (paramView instanceof MaterialButton) {
      if (getChildCount() <= 2) {
        MaterialButton materialButton = (MaterialButton)paramView;
        super.addView(paramView, paramInt, paramLayoutParams);
        if (indexOfChild(paramView) == 1) {
          materialButton.setCheckable(true);
          materialButton.setA11yClassName(Button.class.getName());
          if (Build.VERSION.SDK_INT >= 30) {
            Resources resources = getResources();
            if (materialButton.isChecked()) {
              paramInt = R.string.mtrl_button_expanded_content_description;
            } else {
              paramInt = R.string.mtrl_button_collapsed_content_description;
            } 
            materialButton.setStateDescription(resources.getString(paramInt));
            materialButton.addOnCheckedChangeListener(new MaterialSplitButton$$ExternalSyntheticLambda0(this));
          } 
        } 
        return;
      } 
      throw new IllegalArgumentException("MaterialSplitButton can only hold two MaterialButtons.");
    } 
    throw new IllegalArgumentException("MaterialSplitButton can only hold MaterialButtons.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\button\MaterialSplitButton.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */