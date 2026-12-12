package com.google.android.material.color.utilities;

import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Random;

public final class QuantizerWsmeans {
  private static final int MAX_ITERATIONS = 10;
  
  private static final double MIN_MOVEMENT_DISTANCE = 3.0D;
  
  public static Map<Integer, Integer> quantize(int[] paramArrayOfint1, int[] paramArrayOfint2, int paramInt) {
    Random random = new Random(272008L);
    LinkedHashMap<Object, Object> linkedHashMap2 = new LinkedHashMap<>();
    double[][] arrayOfDouble2 = new double[paramArrayOfint1.length][];
    int[] arrayOfInt2 = new int[paramArrayOfint1.length];
    PointProviderLab pointProviderLab = new PointProviderLab();
    int i = 0;
    int j = 0;
    while (i < paramArrayOfint1.length) {
      int m = paramArrayOfint1[i];
      Integer integer = (Integer)linkedHashMap2.get(Integer.valueOf(m));
      if (integer == null) {
        arrayOfDouble2[j] = pointProviderLab.fromInt(m);
        arrayOfInt2[j] = m;
        j++;
        linkedHashMap2.put(Integer.valueOf(m), Integer.valueOf(1));
      } else {
        linkedHashMap2.put(Integer.valueOf(m), Integer.valueOf(integer.intValue() + 1));
      } 
      i++;
    } 
    int[] arrayOfInt1 = new int[j];
    for (i = 0; i < j; i++)
      arrayOfInt1[i] = ((Integer)linkedHashMap2.get(Integer.valueOf(arrayOfInt2[i]))).intValue(); 
    paramInt = Math.min(paramInt, j);
    int k = paramInt;
    if (paramArrayOfint2.length != 0)
      k = Math.min(paramInt, paramArrayOfint2.length); 
    double[][] arrayOfDouble1 = new double[k][];
    paramInt = 0;
    i = 0;
    while (paramInt < paramArrayOfint2.length) {
      arrayOfDouble1[paramInt] = pointProviderLab.fromInt(paramArrayOfint2[paramInt]);
      i++;
      paramInt++;
    } 
    i = k - i;
    if (i > 0)
      for (paramInt = 0; paramInt < i; paramInt++); 
    int[] arrayOfInt3 = new int[j];
    for (paramInt = 0; paramInt < j; paramInt++)
      arrayOfInt3[paramInt] = random.nextInt(k); 
    int[][] arrayOfInt = new int[k][];
    for (paramInt = 0; paramInt < k; paramInt++)
      arrayOfInt[paramInt] = new int[k]; 
    Distance[][] arrayOfDistance = new Distance[k][];
    for (paramInt = 0; paramInt < k; paramInt++) {
      arrayOfDistance[paramInt] = new Distance[k];
      for (i = 0; i < k; i++)
        arrayOfDistance[paramInt][i] = new Distance(); 
    } 
    paramArrayOfint1 = new int[k];
    i = 0;
    paramInt = j;
    while (i < 10) {
      for (j = 0; j < k; j = i1) {
        int i1 = j + 1;
        int i2;
        for (i2 = i1; i2 < k; i2++) {
          double d = pointProviderLab.distance(arrayOfDouble1[j], arrayOfDouble1[i2]);
          (arrayOfDistance[i2][j]).distance = d;
          (arrayOfDistance[i2][j]).index = j;
          (arrayOfDistance[j][i2]).distance = d;
          (arrayOfDistance[j][i2]).index = i2;
        } 
        Arrays.sort((Object[])arrayOfDistance[j]);
        for (i2 = 0; i2 < k; i2++)
          arrayOfInt[j][i2] = (arrayOfDistance[j][i2]).index; 
      } 
      int n = 0;
      int m;
      for (m = 0; n < paramInt; m = j) {
        double[] arrayOfDouble = arrayOfDouble2[n];
        int i2 = arrayOfInt3[n];
        double d2 = pointProviderLab.distance(arrayOfDouble, arrayOfDouble1[i2]);
        double d1 = d2;
        int i1 = -1;
        j = 0;
        while (j < k) {
          double d;
          if ((arrayOfDistance[i2][j]).distance >= 4.0D * d2) {
            d = d1;
          } else {
            double d3 = pointProviderLab.distance(arrayOfDouble, arrayOfDouble1[j]);
            d = d1;
            if (d3 < d1) {
              i1 = j;
              d = d3;
            } 
          } 
          j++;
          d1 = d;
        } 
        j = m;
        if (i1 != -1) {
          j = m;
          if (Math.abs(Math.sqrt(d1) - Math.sqrt(d2)) > 3.0D) {
            j = m + 1;
            arrayOfInt3[n] = i1;
          } 
        } 
        n++;
      } 
      if (m == 0 && i != 0)
        break; 
      double[] arrayOfDouble4 = new double[k];
      double[] arrayOfDouble5 = new double[k];
      double[] arrayOfDouble3 = new double[k];
      Arrays.fill(paramArrayOfint1, 0);
      for (j = 0; j < paramInt; j++) {
        n = arrayOfInt3[j];
        double[] arrayOfDouble = arrayOfDouble2[j];
        m = arrayOfInt1[j];
        paramArrayOfint1[n] = paramArrayOfint1[n] + m;
        double d3 = arrayOfDouble4[n];
        double d2 = arrayOfDouble[0];
        double d1 = m;
        arrayOfDouble4[n] = d3 + d2 * d1;
        arrayOfDouble5[n] = arrayOfDouble5[n] + arrayOfDouble[1] * d1;
        arrayOfDouble3[n] = arrayOfDouble3[n] + arrayOfDouble[2] * d1;
      } 
      for (j = 0; j < k; j++) {
        m = paramArrayOfint1[j];
        if (m == 0) {
          (new double[3])[0] = 0.0D;
          (new double[3])[1] = 0.0D;
          (new double[3])[2] = 0.0D;
          arrayOfDouble1[j] = new double[3];
        } else {
          double d1 = arrayOfDouble4[j];
          double d3 = m;
          d1 /= d3;
          double d2 = arrayOfDouble5[j] / d3;
          d3 = arrayOfDouble3[j] / d3;
          double[] arrayOfDouble = arrayOfDouble1[j];
          arrayOfDouble[0] = d1;
          arrayOfDouble[1] = d2;
          arrayOfDouble[2] = d3;
        } 
      } 
      i++;
    } 
    LinkedHashMap<Object, Object> linkedHashMap1 = new LinkedHashMap<>();
    for (paramInt = 0; paramInt < k; paramInt++) {
      i = paramArrayOfint1[paramInt];
      if (i != 0) {
        j = pointProviderLab.toInt(arrayOfDouble1[paramInt]);
        if (!linkedHashMap1.containsKey(Integer.valueOf(j)))
          linkedHashMap1.put(Integer.valueOf(j), Integer.valueOf(i)); 
      } 
    } 
    return (Map)linkedHashMap1;
  }
  
  private static final class Distance implements Comparable<Distance> {
    double distance = -1.0D;
    
    int index = -1;
    
    public int compareTo(Distance param1Distance) {
      return Double.valueOf(this.distance).compareTo(Double.valueOf(param1Distance.distance));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\QuantizerWsmeans.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */