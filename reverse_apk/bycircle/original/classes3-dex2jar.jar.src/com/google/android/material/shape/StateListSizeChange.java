package com.google.android.material.shape;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.AttributeSet;
import android.util.StateSet;
import android.util.TypedValue;
import android.util.Xml;
import com.google.android.material.R;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

public class StateListSizeChange {
  private static final int INITIAL_CAPACITY = 10;
  
  private SizeChange defaultSizeChange;
  
  SizeChange[] sizeChanges = new SizeChange[10];
  
  int stateCount;
  
  int[][] stateSpecs = new int[10][];
  
  private void addStateSizeChange(int[] paramArrayOfint, SizeChange paramSizeChange) {
    int i = this.stateCount;
    if (i == 0 || paramArrayOfint.length == 0)
      this.defaultSizeChange = paramSizeChange; 
    if (i >= this.stateSpecs.length)
      growArray(i, i + 10); 
    int[][] arrayOfInt = this.stateSpecs;
    i = this.stateCount;
    arrayOfInt[i] = paramArrayOfint;
    this.sizeChanges[i] = paramSizeChange;
    this.stateCount = i + 1;
  }
  
  public static StateListSizeChange create(Context paramContext, TypedArray paramTypedArray, int paramInt) {
    paramInt = paramTypedArray.getResourceId(paramInt, 0);
    if (paramInt == 0)
      return null; 
    if (!paramContext.getResources().getResourceTypeName(paramInt).equals("xml"))
      return null; 
    try {
      XmlResourceParser xmlResourceParser = paramContext.getResources().getXml(paramInt);
      try {
        StateListSizeChange stateListSizeChange = new StateListSizeChange();
        this();
        AttributeSet attributeSet = Xml.asAttributeSet((XmlPullParser)xmlResourceParser);
        while (true) {
          paramInt = xmlResourceParser.next();
          if (paramInt != 2 && paramInt != 1)
            continue; 
          break;
        } 
        if (paramInt == 2) {
          if (xmlResourceParser.getName().equals("selector"))
            stateListSizeChange.loadSizeChangeFromItems(paramContext, (XmlPullParser)xmlResourceParser, attributeSet, paramContext.getTheme()); 
          return stateListSizeChange;
        } 
        XmlPullParserException xmlPullParserException = new XmlPullParserException();
        this("No start tag found");
        throw xmlPullParserException;
      } finally {
        if (xmlResourceParser != null)
          try {
            xmlResourceParser.close();
          } finally {
            xmlResourceParser = null;
          }  
      } 
    } catch (XmlPullParserException|IOException|android.content.res.Resources.NotFoundException xmlPullParserException) {
      return null;
    } 
  }
  
  private SizeChangeAmount getSizeChangeAmount(TypedArray paramTypedArray, int paramInt, SizeChangeAmount paramSizeChangeAmount) {
    TypedValue typedValue = paramTypedArray.peekValue(paramInt);
    return (typedValue == null) ? paramSizeChangeAmount : ((typedValue.type == 5) ? new SizeChangeAmount(SizeChangeType.PIXELS, TypedValue.complexToDimensionPixelSize(typedValue.data, paramTypedArray.getResources().getDisplayMetrics())) : ((typedValue.type == 6) ? new SizeChangeAmount(SizeChangeType.PERCENT, typedValue.getFraction(1.0F, 1.0F)) : paramSizeChangeAmount));
  }
  
  private void growArray(int paramInt1, int paramInt2) {
    int[][] arrayOfInt = new int[paramInt2][];
    System.arraycopy(this.stateSpecs, 0, arrayOfInt, 0, paramInt1);
    this.stateSpecs = arrayOfInt;
    SizeChange[] arrayOfSizeChange = new SizeChange[paramInt2];
    System.arraycopy(this.sizeChanges, 0, arrayOfSizeChange, 0, paramInt1);
    this.sizeChanges = arrayOfSizeChange;
  }
  
  private int indexOfStateSet(int[] paramArrayOfint) {
    int[][] arrayOfInt = this.stateSpecs;
    for (byte b = 0; b < this.stateCount; b++) {
      if (StateSet.stateSetMatches(arrayOfInt[b], paramArrayOfint))
        return b; 
    } 
    return -1;
  }
  
  private void loadSizeChangeFromItems(Context paramContext, XmlPullParser paramXmlPullParser, AttributeSet paramAttributeSet, Resources.Theme paramTheme) throws XmlPullParserException, IOException {
    int i = paramXmlPullParser.getDepth() + 1;
    while (true) {
      int j = paramXmlPullParser.next();
      if (j != 1) {
        int k = paramXmlPullParser.getDepth();
        if (k >= i || j != 3) {
          TypedArray typedArray;
          if (j != 2 || k > i || !paramXmlPullParser.getName().equals("item"))
            continue; 
          Resources resources = paramContext.getResources();
          if (paramTheme == null) {
            typedArray = resources.obtainAttributes(paramAttributeSet, R.styleable.StateListSizeChange);
          } else {
            typedArray = paramTheme.obtainStyledAttributes(paramAttributeSet, R.styleable.StateListSizeChange, 0, 0);
          } 
          SizeChangeAmount sizeChangeAmount = getSizeChangeAmount(typedArray, R.styleable.StateListSizeChange_widthChange, null);
          typedArray.recycle();
          int m = paramAttributeSet.getAttributeCount();
          int[] arrayOfInt = new int[m];
          k = 0;
          for (j = 0; k < m; j = n) {
            int i1 = paramAttributeSet.getAttributeNameResource(k);
            int n = j;
            if (i1 != R.attr.widthChange) {
              if (paramAttributeSet.getAttributeBooleanValue(k, false)) {
                n = i1;
              } else {
                n = -i1;
              } 
              arrayOfInt[j] = n;
              n = j + 1;
            } 
            k++;
          } 
          addStateSizeChange(StateSet.trimStateSet(arrayOfInt, j), new SizeChange(sizeChangeAmount));
          continue;
        } 
      } 
      break;
    } 
  }
  
  public SizeChange getDefaultSizeChange() {
    return this.defaultSizeChange;
  }
  
  public int getMaxWidthChange(int paramInt) {
    Object object;
    int i = -paramInt;
    byte b = 0;
    while (b < this.stateCount) {
      float f;
      SizeChange sizeChange = this.sizeChanges[b];
      if (sizeChange.widthChange.type == SizeChangeType.PIXELS) {
        f = Math.max(object, sizeChange.widthChange.amount);
      } else {
        Object object1 = object;
        if (sizeChange.widthChange.type == SizeChangeType.PERCENT) {
          f = Math.max(object, paramInt * sizeChange.widthChange.amount);
        } else {
          continue;
        } 
      } 
      int j = (int)f;
      continue;
      b++;
      object = SYNTHETIC_LOCAL_VARIABLE_5;
    } 
    return object;
  }
  
  public SizeChange getSizeChangeForState(int[] paramArrayOfint) {
    SizeChange sizeChange;
    int j = indexOfStateSet(paramArrayOfint);
    int i = j;
    if (j < 0)
      i = indexOfStateSet(StateSet.WILD_CARD); 
    if (i < 0) {
      sizeChange = this.defaultSizeChange;
    } else {
      sizeChange = this.sizeChanges[i];
    } 
    return sizeChange;
  }
  
  public boolean isStateful() {
    int i = this.stateCount;
    boolean bool = true;
    if (i <= 1)
      bool = false; 
    return bool;
  }
  
  public static class SizeChange {
    public StateListSizeChange.SizeChangeAmount widthChange;
    
    SizeChange(SizeChange param1SizeChange) {
      this.widthChange = new StateListSizeChange.SizeChangeAmount(param1SizeChange.widthChange.type, param1SizeChange.widthChange.amount);
    }
    
    SizeChange(StateListSizeChange.SizeChangeAmount param1SizeChangeAmount) {
      this.widthChange = param1SizeChangeAmount;
    }
  }
  
  public static class SizeChangeAmount {
    float amount;
    
    StateListSizeChange.SizeChangeType type;
    
    SizeChangeAmount(StateListSizeChange.SizeChangeType param1SizeChangeType, float param1Float) {
      this.type = param1SizeChangeType;
      this.amount = param1Float;
    }
    
    public int getChange(int param1Int) {
      return (this.type == StateListSizeChange.SizeChangeType.PERCENT) ? (int)(this.amount * param1Int) : ((this.type == StateListSizeChange.SizeChangeType.PIXELS) ? (int)this.amount : 0);
    }
  }
  
  public enum SizeChangeType {
    PERCENT, PIXELS;
    
    private static final SizeChangeType[] $VALUES = $values();
    
    static {
    
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\StateListSizeChange.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */