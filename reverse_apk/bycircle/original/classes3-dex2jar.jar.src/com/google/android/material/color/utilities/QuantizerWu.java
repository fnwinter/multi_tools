package com.google.android.material.color.utilities;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public final class QuantizerWu implements Quantizer {
  private static final int INDEX_BITS = 5;
  
  private static final int INDEX_COUNT = 33;
  
  private static final int TOTAL_SIZE = 35937;
  
  Box[] cubes;
  
  double[] moments;
  
  int[] momentsB;
  
  int[] momentsG;
  
  int[] momentsR;
  
  int[] weights;
  
  static int bottom(Box paramBox, Direction paramDirection, int[] paramArrayOfint) {
    int i = paramDirection.ordinal();
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          int m = -paramArrayOfint[getIndex(paramBox.r1, paramBox.g1, paramBox.b0)] + paramArrayOfint[getIndex(paramBox.r1, paramBox.g0, paramBox.b0)] + paramArrayOfint[getIndex(paramBox.r0, paramBox.g1, paramBox.b0)];
          i = paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b0)];
          return m - i;
        } 
        throw new IllegalArgumentException("unexpected direction " + paramDirection);
      } 
      int k = -paramArrayOfint[getIndex(paramBox.r1, paramBox.g0, paramBox.b1)] + paramArrayOfint[getIndex(paramBox.r1, paramBox.g0, paramBox.b0)] + paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b1)];
      i = paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b0)];
      return k - i;
    } 
    int j = -paramArrayOfint[getIndex(paramBox.r0, paramBox.g1, paramBox.b1)] + paramArrayOfint[getIndex(paramBox.r0, paramBox.g1, paramBox.b0)] + paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b1)];
    i = paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b0)];
    return j - i;
  }
  
  static int getIndex(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt1 << 10) + (paramInt1 << 6) + paramInt1 + (paramInt2 << 5) + paramInt2 + paramInt3;
  }
  
  static int top(Box paramBox, Direction paramDirection, int paramInt, int[] paramArrayOfint) {
    int i = paramDirection.ordinal();
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          i = paramArrayOfint[getIndex(paramBox.r1, paramBox.g1, paramInt)] - paramArrayOfint[getIndex(paramBox.r1, paramBox.g0, paramInt)] - paramArrayOfint[getIndex(paramBox.r0, paramBox.g1, paramInt)];
          paramInt = paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramInt)];
          return i + paramInt;
        } 
        throw new IllegalArgumentException("unexpected direction " + paramDirection);
      } 
      i = paramArrayOfint[getIndex(paramBox.r1, paramInt, paramBox.b1)] - paramArrayOfint[getIndex(paramBox.r1, paramInt, paramBox.b0)] - paramArrayOfint[getIndex(paramBox.r0, paramInt, paramBox.b1)];
      paramInt = paramArrayOfint[getIndex(paramBox.r0, paramInt, paramBox.b0)];
      return i + paramInt;
    } 
    i = paramArrayOfint[getIndex(paramInt, paramBox.g1, paramBox.b1)] - paramArrayOfint[getIndex(paramInt, paramBox.g1, paramBox.b0)] - paramArrayOfint[getIndex(paramInt, paramBox.g0, paramBox.b1)];
    paramInt = paramArrayOfint[getIndex(paramInt, paramBox.g0, paramBox.b0)];
    return i + paramInt;
  }
  
  static int volume(Box paramBox, int[] paramArrayOfint) {
    return paramArrayOfint[getIndex(paramBox.r1, paramBox.g1, paramBox.b1)] - paramArrayOfint[getIndex(paramBox.r1, paramBox.g1, paramBox.b0)] - paramArrayOfint[getIndex(paramBox.r1, paramBox.g0, paramBox.b1)] + paramArrayOfint[getIndex(paramBox.r1, paramBox.g0, paramBox.b0)] - paramArrayOfint[getIndex(paramBox.r0, paramBox.g1, paramBox.b1)] + paramArrayOfint[getIndex(paramBox.r0, paramBox.g1, paramBox.b0)] + paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b1)] - paramArrayOfint[getIndex(paramBox.r0, paramBox.g0, paramBox.b0)];
  }
  
  void constructHistogram(Map<Integer, Integer> paramMap) {
    this.weights = new int[35937];
    this.momentsR = new int[35937];
    this.momentsG = new int[35937];
    this.momentsB = new int[35937];
    this.moments = new double[35937];
    for (Map.Entry<Integer, Integer> entry : paramMap.entrySet()) {
      int m = ((Integer)entry.getKey()).intValue();
      int j = ((Integer)entry.getValue()).intValue();
      int i = ColorUtils.redFromArgb(m);
      int k = ColorUtils.greenFromArgb(m);
      int n = ColorUtils.blueFromArgb(m);
      m = getIndex((i >> 3) + 1, (k >> 3) + 1, (n >> 3) + 1);
      int[] arrayOfInt = this.weights;
      arrayOfInt[m] = arrayOfInt[m] + j;
      arrayOfInt = this.momentsR;
      arrayOfInt[m] = arrayOfInt[m] + i * j;
      arrayOfInt = this.momentsG;
      arrayOfInt[m] = arrayOfInt[m] + k * j;
      arrayOfInt = this.momentsB;
      arrayOfInt[m] = arrayOfInt[m] + n * j;
      double[] arrayOfDouble = this.moments;
      arrayOfDouble[m] = arrayOfDouble[m] + (j * (i * i + k * k + n * n));
    } 
  }
  
  CreateBoxesResult createBoxes(int paramInt) {
    this.cubes = new Box[paramInt];
    int i;
    for (i = 0; i < paramInt; i++)
      this.cubes[i] = new Box(); 
    double[] arrayOfDouble = new double[paramInt];
    Box box = this.cubes[0];
    box.r1 = 32;
    box.g1 = 32;
    box.b1 = 32;
    int j = 0;
    i = 1;
    while (true) {
      if (i < paramInt) {
        int k;
        Box[] arrayOfBox = this.cubes;
        if (cut(arrayOfBox[j], arrayOfBox[i]).booleanValue()) {
          double d1;
          if ((this.cubes[j]).vol > 1) {
            d1 = variance(this.cubes[j]);
          } else {
            d1 = 0.0D;
          } 
          arrayOfDouble[j] = d1;
          if ((this.cubes[i]).vol > 1) {
            d1 = variance(this.cubes[i]);
          } else {
            d1 = 0.0D;
          } 
          arrayOfDouble[i] = d1;
          k = i;
        } else {
          arrayOfDouble[j] = 0.0D;
          k = i - 1;
        } 
        double d = arrayOfDouble[0];
        j = 0;
        i = 1;
        while (i <= k) {
          double d2 = arrayOfDouble[i];
          double d1 = d;
          if (d2 > d) {
            j = i;
            d1 = d2;
          } 
          i++;
          d = d1;
        } 
        if (d <= 0.0D) {
          i = k + 1;
          break;
        } 
        i = k + 1;
        continue;
      } 
      i = paramInt;
      break;
    } 
    return new CreateBoxesResult(paramInt, i);
  }
  
  void createMoments() {
    for (byte b = 1; b < 33; b++) {
      int[] arrayOfInt3 = new int[33];
      int[] arrayOfInt1 = new int[33];
      int[] arrayOfInt2 = new int[33];
      int[] arrayOfInt4 = new int[33];
      double[] arrayOfDouble = new double[33];
      for (byte b1 = 1; b1 < 33; b1++) {
        int m = 0;
        int i = 0;
        double d = 0.0D;
        byte b2 = 1;
        int k = 0;
        int j = k;
        while (b2 < 33) {
          int n = getIndex(b, b1, b2);
          m += this.weights[n];
          k += this.momentsR[n];
          j += this.momentsG[n];
          i += this.momentsB[n];
          d += this.moments[n];
          arrayOfInt3[b2] = arrayOfInt3[b2] + m;
          arrayOfInt1[b2] = arrayOfInt1[b2] + k;
          arrayOfInt2[b2] = arrayOfInt2[b2] + j;
          arrayOfInt4[b2] = arrayOfInt4[b2] + i;
          arrayOfDouble[b2] = arrayOfDouble[b2] + d;
          int i1 = getIndex(b - 1, b1, b2);
          int[] arrayOfInt = this.weights;
          arrayOfInt[n] = arrayOfInt[i1] + arrayOfInt3[b2];
          arrayOfInt = this.momentsR;
          arrayOfInt[n] = arrayOfInt[i1] + arrayOfInt1[b2];
          arrayOfInt = this.momentsG;
          arrayOfInt[n] = arrayOfInt[i1] + arrayOfInt2[b2];
          arrayOfInt = this.momentsB;
          arrayOfInt[n] = arrayOfInt[i1] + arrayOfInt4[b2];
          double[] arrayOfDouble1 = this.moments;
          arrayOfDouble1[n] = arrayOfDouble1[i1] + arrayOfDouble[b2];
          b2++;
        } 
      } 
    } 
  }
  
  List<Integer> createResult(int paramInt) {
    ArrayList<Integer> arrayList = new ArrayList();
    for (byte b = 0; b < paramInt; b++) {
      Box box = this.cubes[b];
      int i = volume(box, this.weights);
      if (i > 0) {
        int k = volume(box, this.momentsR) / i;
        int j = volume(box, this.momentsG) / i;
        arrayList.add(Integer.valueOf(volume(box, this.momentsB) / i & 0xFF | (k & 0xFF) << 16 | 0xFF000000 | (j & 0xFF) << 8));
      } 
    } 
    return arrayList;
  }
  
  Boolean cut(Box paramBox1, Box paramBox2) {
    Direction direction;
    int m = volume(paramBox1, this.momentsR);
    int i = volume(paramBox1, this.momentsG);
    int k = volume(paramBox1, this.momentsB);
    int j = volume(paramBox1, this.weights);
    MaximizeResult maximizeResult1 = maximize(paramBox1, Direction.RED, paramBox1.r0 + 1, paramBox1.r1, m, i, k, j);
    MaximizeResult maximizeResult3 = maximize(paramBox1, Direction.GREEN, paramBox1.g0 + 1, paramBox1.g1, m, i, k, j);
    MaximizeResult maximizeResult2 = maximize(paramBox1, Direction.BLUE, paramBox1.b0 + 1, paramBox1.b1, m, i, k, j);
    double d1 = maximizeResult1.maximum;
    double d2 = maximizeResult3.maximum;
    double d3 = maximizeResult2.maximum;
    if (d1 >= d2 && d1 >= d3) {
      if (maximizeResult1.cutLocation < 0)
        return Boolean.valueOf(false); 
      direction = Direction.RED;
    } else if (d2 >= d1 && d2 >= d3) {
      direction = Direction.GREEN;
    } else {
      direction = Direction.BLUE;
    } 
    paramBox2.r1 = paramBox1.r1;
    paramBox2.g1 = paramBox1.g1;
    paramBox2.b1 = paramBox1.b1;
    i = direction.ordinal();
    if (i != 0) {
      if (i != 1) {
        if (i == 2) {
          paramBox1.b1 = maximizeResult2.cutLocation;
          paramBox2.r0 = paramBox1.r0;
          paramBox2.g0 = paramBox1.g0;
          paramBox2.b0 = paramBox1.b1;
        } 
      } else {
        paramBox1.g1 = maximizeResult3.cutLocation;
        paramBox2.r0 = paramBox1.r0;
        paramBox2.g0 = paramBox1.g1;
        paramBox2.b0 = paramBox1.b0;
      } 
    } else {
      paramBox1.r1 = maximizeResult1.cutLocation;
      paramBox2.r0 = paramBox1.r1;
      paramBox2.g0 = paramBox1.g0;
      paramBox2.b0 = paramBox1.b0;
    } 
    paramBox1.vol = (paramBox1.r1 - paramBox1.r0) * (paramBox1.g1 - paramBox1.g0) * (paramBox1.b1 - paramBox1.b0);
    paramBox2.vol = (paramBox2.r1 - paramBox2.r0) * (paramBox2.g1 - paramBox2.g0) * (paramBox2.b1 - paramBox2.b0);
    return Boolean.valueOf(true);
  }
  
  MaximizeResult maximize(Box paramBox, Direction paramDirection, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    int i = bottom(paramBox, paramDirection, this.momentsR);
    int k = bottom(paramBox, paramDirection, this.momentsG);
    int m = bottom(paramBox, paramDirection, this.momentsB);
    int n = bottom(paramBox, paramDirection, this.weights);
    int j = -1;
    double d;
    for (d = 0.0D; paramInt1 < paramInt2; d = d1) {
      double d1;
      int i1 = top(paramBox, paramDirection, paramInt1, this.momentsR) + i;
      int i3 = top(paramBox, paramDirection, paramInt1, this.momentsG) + k;
      int i4 = top(paramBox, paramDirection, paramInt1, this.momentsB) + m;
      int i2 = top(paramBox, paramDirection, paramInt1, this.weights) + n;
      if (i2 == 0) {
        d1 = d;
      } else {
        d1 = (i1 * i1 + i3 * i3 + i4 * i4) / i2;
        i1 = paramInt3 - i1;
        i3 = paramInt4 - i3;
        i4 = paramInt5 - i4;
        i2 = paramInt6 - i2;
        if (i2 == 0) {
          d1 = d;
        } else {
          double d2 = d1 + (i1 * i1 + i3 * i3 + i4 * i4) / i2;
          d1 = d;
          if (d2 > d) {
            d1 = d2;
            j = paramInt1;
          } 
        } 
      } 
      paramInt1++;
    } 
    return new MaximizeResult(j, d);
  }
  
  public QuantizerResult quantize(int[] paramArrayOfint, int paramInt) {
    constructHistogram(((new QuantizerMap()).quantize(paramArrayOfint, paramInt)).colorToCount);
    createMoments();
    List<Integer> list = createResult((createBoxes(paramInt)).resultCount);
    LinkedHashMap<Object, Object> linkedHashMap = new LinkedHashMap<>();
    Iterator<Integer> iterator = list.iterator();
    while (iterator.hasNext())
      linkedHashMap.put(Integer.valueOf(((Integer)iterator.next()).intValue()), Integer.valueOf(0)); 
    return new QuantizerResult((Map)linkedHashMap);
  }
  
  double variance(Box paramBox) {
    int i = volume(paramBox, this.momentsR);
    int k = volume(paramBox, this.momentsG);
    int m = volume(paramBox, this.momentsB);
    double d4 = this.moments[getIndex(paramBox.r1, paramBox.g1, paramBox.b1)];
    double d7 = this.moments[getIndex(paramBox.r1, paramBox.g1, paramBox.b0)];
    double d6 = this.moments[getIndex(paramBox.r1, paramBox.g0, paramBox.b1)];
    double d1 = this.moments[getIndex(paramBox.r1, paramBox.g0, paramBox.b0)];
    double d5 = this.moments[getIndex(paramBox.r0, paramBox.g1, paramBox.b1)];
    double d3 = this.moments[getIndex(paramBox.r0, paramBox.g1, paramBox.b0)];
    double d8 = this.moments[getIndex(paramBox.r0, paramBox.g0, paramBox.b1)];
    double d2 = this.moments[getIndex(paramBox.r0, paramBox.g0, paramBox.b0)];
    int j = volume(paramBox, this.weights);
    return d4 - d7 - d6 + d1 - d5 + d3 + d8 - d2 - (i * i + k * k + m * m) / j;
  }
  
  private static final class Box {
    int b0 = 0;
    
    int b1 = 0;
    
    int g0 = 0;
    
    int g1 = 0;
    
    int r0 = 0;
    
    int r1 = 0;
    
    int vol = 0;
    
    private Box() {}
  }
  
  private static final class CreateBoxesResult {
    int resultCount;
    
    CreateBoxesResult(int param1Int1, int param1Int2) {
      this.resultCount = param1Int2;
    }
  }
  
  private enum Direction {
    BLUE, GREEN, RED;
    
    private static final Direction[] $VALUES;
    
    static {
      BLUE = new Direction("BLUE", 2);
      $VALUES = $values();
    }
  }
  
  private static final class MaximizeResult {
    int cutLocation;
    
    double maximum;
    
    MaximizeResult(int param1Int, double param1Double) {
      this.cutLocation = param1Int;
      this.maximum = param1Double;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\QuantizerWu.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */