package com.google.zxing.common;

import java.nio.charset.Charset;
import java.util.ArrayList;

public class MinimalECIInput implements ECIInput {
  private static final int COST_PER_ECI = 3;
  
  private final int[] bytes;
  
  private final int fnc1;
  
  public MinimalECIInput(String paramString, Charset paramCharset, int paramInt) {
    int[] arrayOfInt;
    this.fnc1 = paramInt;
    ECIEncoderSet eCIEncoderSet = new ECIEncoderSet(paramString, paramCharset, paramInt);
    if (eCIEncoderSet.length() == 1) {
      this.bytes = new int[paramString.length()];
      for (byte b = 0; b < this.bytes.length; b++) {
        char c1 = paramString.charAt(b);
        arrayOfInt = this.bytes;
        char c = c1;
        if (c1 == paramInt)
          c = 'Ϩ'; 
        arrayOfInt[b] = c;
      } 
    } else {
      this.bytes = encodeMinimally(paramString, (ECIEncoderSet)arrayOfInt, paramInt);
    } 
  }
  
  static void addEdge(InputEdge[][] paramArrayOfInputEdge, int paramInt, InputEdge paramInputEdge) {
    if (paramArrayOfInputEdge[paramInt][paramInputEdge.encoderIndex] == null || (paramArrayOfInputEdge[paramInt][paramInputEdge.encoderIndex]).cachedTotalSize > paramInputEdge.cachedTotalSize)
      paramArrayOfInputEdge[paramInt][paramInputEdge.encoderIndex] = paramInputEdge; 
  }
  
  static void addEdges(String paramString, ECIEncoderSet paramECIEncoderSet, InputEdge[][] paramArrayOfInputEdge, int paramInt1, InputEdge paramInputEdge, int paramInt2) {
    byte b;
    char c = paramString.charAt(paramInt1);
    int i = paramECIEncoderSet.length();
    if (paramECIEncoderSet.getPriorityEncoderIndex() >= 0 && (c == paramInt2 || paramECIEncoderSet.canEncode(c, paramECIEncoderSet.getPriorityEncoderIndex()))) {
      b = paramECIEncoderSet.getPriorityEncoderIndex();
      i = b + 1;
    } else {
      b = 0;
    } 
    while (b < i) {
      if (c == paramInt2 || paramECIEncoderSet.canEncode(c, b))
        addEdge(paramArrayOfInputEdge, paramInt1 + 1, new InputEdge(c, paramECIEncoderSet, b, paramInputEdge, paramInt2)); 
      b++;
    } 
  }
  
  static int[] encodeMinimally(String paramString, ECIEncoderSet paramECIEncoderSet, int paramInt) {
    int[] arrayOfInt;
    int m = paramString.length();
    int i = paramECIEncoderSet.length();
    boolean bool = false;
    InputEdge[][] arrayOfInputEdge = new InputEdge[m + 1][i];
    addEdges(paramString, paramECIEncoderSet, arrayOfInputEdge, 0, null, paramInt);
    for (i = 1; i <= m; i++) {
      byte b;
      for (b = 0; b < paramECIEncoderSet.length(); b++) {
        InputEdge inputEdge = arrayOfInputEdge[i][b];
        if (inputEdge != null && i < m)
          addEdges(paramString, paramECIEncoderSet, arrayOfInputEdge, i, inputEdge, paramInt); 
      } 
      for (b = 0; b < paramECIEncoderSet.length(); b++)
        arrayOfInputEdge[i - 1][b] = null; 
    } 
    int j = -1;
    int k = Integer.MAX_VALUE;
    paramInt = 0;
    while (paramInt < paramECIEncoderSet.length()) {
      InputEdge inputEdge = arrayOfInputEdge[m][paramInt];
      int n = k;
      i = j;
      if (inputEdge != null) {
        n = k;
        i = j;
        if (inputEdge.cachedTotalSize < k) {
          n = inputEdge.cachedTotalSize;
          i = paramInt;
        } 
      } 
      paramInt++;
      k = n;
      j = i;
    } 
    if (j >= 0) {
      ArrayList<Integer> arrayList = new ArrayList();
      for (InputEdge inputEdge = arrayOfInputEdge[m][j]; inputEdge != null; inputEdge = inputEdge.previous) {
        if (inputEdge.isFNC1()) {
          arrayList.add(0, Integer.valueOf(1000));
        } else {
          byte[] arrayOfByte = paramECIEncoderSet.encode(inputEdge.c, inputEdge.encoderIndex);
          for (paramInt = arrayOfByte.length - 1; paramInt >= 0; paramInt--)
            arrayList.add(0, Integer.valueOf(arrayOfByte[paramInt] & 0xFF)); 
        } 
        if (inputEdge.previous == null) {
          paramInt = 0;
        } else {
          paramInt = inputEdge.previous.encoderIndex;
        } 
        if (paramInt != inputEdge.encoderIndex)
          arrayList.add(0, Integer.valueOf(paramECIEncoderSet.getECIValue(inputEdge.encoderIndex) + 256)); 
      } 
      i = arrayList.size();
      arrayOfInt = new int[i];
      for (paramInt = bool; paramInt < i; paramInt++)
        arrayOfInt[paramInt] = ((Integer)arrayList.get(paramInt)).intValue(); 
      return arrayOfInt;
    } 
    throw new IllegalStateException("Failed to encode \"" + arrayOfInt + "\"");
  }
  
  public char charAt(int paramInt) {
    if (paramInt >= 0 && paramInt < length()) {
      if (!isECI(paramInt)) {
        if (isFNC1(paramInt)) {
          paramInt = this.fnc1;
        } else {
          paramInt = this.bytes[paramInt];
        } 
        return (char)paramInt;
      } 
      throw new IllegalArgumentException("value at " + paramInt + " is not a character but an ECI");
    } 
    throw new IndexOutOfBoundsException("" + paramInt);
  }
  
  public int getECIValue(int paramInt) {
    if (paramInt >= 0 && paramInt < length()) {
      if (isECI(paramInt))
        return this.bytes[paramInt] - 256; 
      throw new IllegalArgumentException("value at " + paramInt + " is not an ECI but a character");
    } 
    throw new IndexOutOfBoundsException("" + paramInt);
  }
  
  public int getFNC1Character() {
    return this.fnc1;
  }
  
  public boolean haveNCharacters(int paramInt1, int paramInt2) {
    if (paramInt1 + paramInt2 - 1 >= this.bytes.length)
      return false; 
    for (byte b = 0; b < paramInt2; b++) {
      if (isECI(paramInt1 + b))
        return false; 
    } 
    return true;
  }
  
  public boolean isECI(int paramInt) {
    if (paramInt >= 0 && paramInt < length()) {
      boolean bool;
      paramInt = this.bytes[paramInt];
      if (paramInt > 255 && paramInt <= 999) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
    throw new IndexOutOfBoundsException("" + paramInt);
  }
  
  public boolean isFNC1(int paramInt) {
    if (paramInt >= 0 && paramInt < length()) {
      boolean bool;
      if (this.bytes[paramInt] == 1000) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    } 
    throw new IndexOutOfBoundsException("" + paramInt);
  }
  
  public int length() {
    return this.bytes.length;
  }
  
  public CharSequence subSequence(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0 && paramInt1 <= paramInt2 && paramInt2 <= length()) {
      StringBuilder stringBuilder = new StringBuilder();
      while (paramInt1 < paramInt2) {
        if (!isECI(paramInt1)) {
          stringBuilder.append(charAt(paramInt1));
          paramInt1++;
          continue;
        } 
        throw new IllegalArgumentException("value at " + paramInt1 + " is not a character but an ECI");
      } 
      return stringBuilder;
    } 
    throw new IndexOutOfBoundsException("" + paramInt1);
  }
  
  public String toString() {
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < length(); b++) {
      if (b > 0)
        stringBuilder.append(", "); 
      if (isECI(b)) {
        stringBuilder.append("ECI(");
        stringBuilder.append(getECIValue(b));
        stringBuilder.append(')');
      } else if (charAt(b) < '') {
        stringBuilder.append('\'');
        stringBuilder.append(charAt(b));
        stringBuilder.append('\'');
      } else {
        stringBuilder.append(charAt(b));
      } 
    } 
    return stringBuilder.toString();
  }
  
  private static final class InputEdge {
    private final char c;
    
    private final int cachedTotalSize;
    
    private final int encoderIndex;
    
    private final InputEdge previous;
    
    private InputEdge(char param1Char, ECIEncoderSet param1ECIEncoderSet, int param1Int1, InputEdge param1InputEdge, int param1Int2) {
      char c;
      int j;
      if (param1Char == param1Int2) {
        c = 'Ϩ';
      } else {
        c = param1Char;
      } 
      this.c = c;
      this.encoderIndex = param1Int1;
      this.previous = param1InputEdge;
      if (c == 'Ϩ') {
        param1Int2 = 1;
      } else {
        param1Int2 = (param1ECIEncoderSet.encode(param1Char, param1Int1)).length;
      } 
      if (param1InputEdge == null) {
        j = 0;
      } else {
        j = param1InputEdge.encoderIndex;
      } 
      int i = param1Int2;
      if (j != param1Int1)
        i = param1Int2 + 3; 
      param1Int1 = i;
      if (param1InputEdge != null)
        param1Int1 = i + param1InputEdge.cachedTotalSize; 
      this.cachedTotalSize = param1Int1;
    }
    
    boolean isFNC1() {
      boolean bool;
      if (this.c == 'Ϩ') {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\MinimalECIInput.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */