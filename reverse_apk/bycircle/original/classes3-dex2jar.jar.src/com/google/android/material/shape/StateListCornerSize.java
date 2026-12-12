package com.google.android.material.shape;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.AttributeSet;
import android.util.StateSet;
import android.util.Xml;
import com.google.android.material.R;
import java.io.IOException;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

public class StateListCornerSize {
  private static final int INITIAL_CAPACITY = 10;
  
  CornerSize[] cornerSizes = new CornerSize[10];
  
  private CornerSize defaultCornerSize;
  
  int stateCount;
  
  int[][] stateSpecs = new int[10][];
  
  private void addStateCornerSize(int[] paramArrayOfint, CornerSize paramCornerSize) {
    int i = this.stateCount;
    if (i == 0 || paramArrayOfint.length == 0)
      this.defaultCornerSize = paramCornerSize; 
    if (i >= this.stateSpecs.length)
      growArray(i, i + 10); 
    int[][] arrayOfInt = this.stateSpecs;
    i = this.stateCount;
    arrayOfInt[i] = paramArrayOfint;
    this.cornerSizes[i] = paramCornerSize;
    this.stateCount = i + 1;
  }
  
  public static StateListCornerSize create(Context paramContext, TypedArray paramTypedArray, int paramInt, CornerSize paramCornerSize) {
    int i = paramTypedArray.getResourceId(paramInt, 0);
    if (i == 0)
      return create(ShapeAppearanceModel.getCornerSize(paramTypedArray, paramInt, paramCornerSize)); 
    if (!paramContext.getResources().getResourceTypeName(i).equals("xml"))
      return create(ShapeAppearanceModel.getCornerSize(paramTypedArray, paramInt, paramCornerSize)); 
    try {
      XmlResourceParser xmlResourceParser = paramContext.getResources().getXml(i);
      try {
        StateListCornerSize stateListCornerSize = new StateListCornerSize();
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
            stateListCornerSize.loadCornerSizesFromItems(paramContext, (XmlPullParser)xmlResourceParser, attributeSet, paramContext.getTheme()); 
          return stateListCornerSize;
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
      return create(paramCornerSize);
    } 
  }
  
  public static StateListCornerSize create(CornerSize paramCornerSize) {
    StateListCornerSize stateListCornerSize = new StateListCornerSize();
    stateListCornerSize.addStateCornerSize(StateSet.WILD_CARD, paramCornerSize);
    return stateListCornerSize;
  }
  
  private void growArray(int paramInt1, int paramInt2) {
    int[][] arrayOfInt = new int[paramInt2][];
    System.arraycopy(this.stateSpecs, 0, arrayOfInt, 0, paramInt1);
    this.stateSpecs = arrayOfInt;
    CornerSize[] arrayOfCornerSize = new CornerSize[paramInt2];
    System.arraycopy(this.cornerSizes, 0, arrayOfCornerSize, 0, paramInt1);
    this.cornerSizes = arrayOfCornerSize;
  }
  
  private int indexOfStateSet(int[] paramArrayOfint) {
    int[][] arrayOfInt = this.stateSpecs;
    for (byte b = 0; b < this.stateCount; b++) {
      if (StateSet.stateSetMatches(arrayOfInt[b], paramArrayOfint))
        return b; 
    } 
    return -1;
  }
  
  private void loadCornerSizesFromItems(Context paramContext, XmlPullParser paramXmlPullParser, AttributeSet paramAttributeSet, Resources.Theme paramTheme) throws XmlPullParserException, IOException {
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
            typedArray = resources.obtainAttributes(paramAttributeSet, R.styleable.ShapeAppearance);
          } else {
            typedArray = paramTheme.obtainStyledAttributes(paramAttributeSet, R.styleable.ShapeAppearance, 0, 0);
          } 
          CornerSize cornerSize = ShapeAppearanceModel.getCornerSize(typedArray, R.styleable.ShapeAppearance_cornerSize, new AbsoluteCornerSize(0.0F));
          typedArray.recycle();
          int m = paramAttributeSet.getAttributeCount();
          int[] arrayOfInt = new int[m];
          k = 0;
          for (j = 0; k < m; j = n) {
            int i1 = paramAttributeSet.getAttributeNameResource(k);
            int n = j;
            if (i1 != R.attr.cornerSize) {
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
          addStateCornerSize(StateSet.trimStateSet(arrayOfInt, j), cornerSize);
          continue;
        } 
      } 
      break;
    } 
  }
  
  public CornerSize getCornerSizeForState(int[] paramArrayOfint) {
    CornerSize cornerSize;
    int j = indexOfStateSet(paramArrayOfint);
    int i = j;
    if (j < 0)
      i = indexOfStateSet(StateSet.WILD_CARD); 
    if (i < 0) {
      cornerSize = this.defaultCornerSize;
    } else {
      cornerSize = this.cornerSizes[i];
    } 
    return cornerSize;
  }
  
  public CornerSize getDefaultCornerSize() {
    return this.defaultCornerSize;
  }
  
  public boolean isStateful() {
    int i = this.stateCount;
    boolean bool = true;
    if (i <= 1)
      bool = false; 
    return bool;
  }
  
  public StateListCornerSize withTransformedCornerSizes(ShapeAppearanceModel.CornerSizeUnaryOperator paramCornerSizeUnaryOperator) {
    StateListCornerSize stateListCornerSize = new StateListCornerSize();
    stateListCornerSize.stateCount = this.stateCount;
    int[][] arrayOfInt2 = new int[this.stateSpecs.length][];
    stateListCornerSize.stateSpecs = arrayOfInt2;
    int[][] arrayOfInt1 = this.stateSpecs;
    int i = arrayOfInt1.length;
    byte b = 0;
    System.arraycopy(arrayOfInt1, 0, arrayOfInt2, 0, i);
    stateListCornerSize.cornerSizes = new CornerSize[this.cornerSizes.length];
    while (b < this.stateCount) {
      stateListCornerSize.cornerSizes[b] = paramCornerSizeUnaryOperator.apply(this.cornerSizes[b]);
      b++;
    } 
    return stateListCornerSize;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\StateListCornerSize.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */