package com.google.android.material.button;

import android.view.inspector.InspectionCompanion;
import android.view.inspector.PropertyMapper;
import android.view.inspector.PropertyReader;
import com.google.android.material.R;

public final class MaterialButton$InspectionCompanion implements InspectionCompanion<MaterialButton> {
  private int mIconPaddingId;
  
  private boolean mPropertiesMapped = false;
  
  public void mapProperties(PropertyMapper paramPropertyMapper) {
    this.mIconPaddingId = paramPropertyMapper.mapInt("iconPadding", R.attr.iconPadding);
    this.mPropertiesMapped = true;
  }
  
  public void readProperties(MaterialButton paramMaterialButton, PropertyReader paramPropertyReader) {
    if (this.mPropertiesMapped) {
      paramPropertyReader.readInt(this.mIconPaddingId, paramMaterialButton.getIconPadding());
      return;
    } 
    throw new InspectionCompanion.UninitializedPropertyMapException();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\button\MaterialButton$InspectionCompanion.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */