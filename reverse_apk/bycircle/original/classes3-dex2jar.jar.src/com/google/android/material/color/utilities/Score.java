package com.google.android.material.color.utilities;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

public final class Score {
  private static final int BLUE_500 = -12417548;
  
  private static final double CUTOFF_CHROMA = 5.0D;
  
  private static final double CUTOFF_EXCITED_PROPORTION = 0.01D;
  
  private static final int MAX_COLOR_COUNT = 4;
  
  private static final double TARGET_CHROMA = 48.0D;
  
  private static final double WEIGHT_CHROMA_ABOVE = 0.3D;
  
  private static final double WEIGHT_CHROMA_BELOW = 0.1D;
  
  private static final double WEIGHT_PROPORTION = 0.7D;
  
  public static List<Integer> score(Map<Integer, Integer> paramMap) {
    return score(paramMap, 4, -12417548, true);
  }
  
  public static List<Integer> score(Map<Integer, Integer> paramMap, int paramInt) {
    return score(paramMap, paramInt, -12417548, true);
  }
  
  public static List<Integer> score(Map<Integer, Integer> paramMap, int paramInt1, int paramInt2) {
    return score(paramMap, paramInt1, paramInt2, true);
  }
  
  public static List<Integer> score(Map<Integer, Integer> paramMap, int paramInt1, int paramInt2, boolean paramBoolean) {
    ArrayList<Hct> arrayList1 = new ArrayList();
    int[] arrayOfInt = new int[360];
    Iterator<Map.Entry> iterator1 = paramMap.entrySet().iterator();
    double d;
    for (d = 0.0D; iterator1.hasNext(); d += j) {
      Map.Entry entry = iterator1.next();
      Hct hct = Hct.fromInt(((Integer)entry.getKey()).intValue());
      arrayList1.add(hct);
      int i = (int)Math.floor(hct.getHue());
      int j = ((Integer)entry.getValue()).intValue();
      arrayOfInt[i] = arrayOfInt[i] + j;
    } 
    double[] arrayOfDouble = new double[360];
    byte b;
    for (b = 0; b < 'Ũ'; b++) {
      double d1 = arrayOfInt[b] / d;
      for (int i = b - 14; i < b + 16; i++) {
        int j = MathUtils.sanitizeDegreesInt(i);
        arrayOfDouble[j] = arrayOfDouble[j] + d1;
      } 
    } 
    ArrayList<ScoredHCT> arrayList = new ArrayList();
    for (Hct hct : arrayList1) {
      double d1 = arrayOfDouble[MathUtils.sanitizeDegreesInt((int)Math.round(hct.getHue()))];
      if (paramBoolean && (hct.getChroma() < 5.0D || d1 <= 0.01D))
        continue; 
      if (hct.getChroma() < 48.0D) {
        d = 0.1D;
      } else {
        d = 0.3D;
      } 
      arrayList.add(new ScoredHCT(hct, d1 * 100.0D * 0.7D + (hct.getChroma() - 48.0D) * d));
    } 
    Collections.sort(arrayList, new ScoredComparator());
    arrayList1 = new ArrayList<>();
    for (b = 90; b >= 15; b--) {
      arrayList1.clear();
      Iterator<ScoredHCT> iterator2 = arrayList.iterator();
      while (iterator2.hasNext()) {
        Hct hct = ((ScoredHCT)iterator2.next()).hct;
        Iterator<Hct> iterator3 = arrayList1.iterator();
        while (true) {
          if (iterator3.hasNext()) {
            Hct hct1 = iterator3.next();
            if (MathUtils.differenceDegrees(hct.getHue(), hct1.getHue()) < b)
              break; 
            continue;
          } 
          arrayList1.add(hct);
          break;
        } 
        if (arrayList1.size() >= paramInt1)
          break; 
      } 
      if (arrayList1.size() >= paramInt1)
        break; 
    } 
    arrayList = new ArrayList<>();
    if (arrayList1.isEmpty()) {
      arrayList.add(Integer.valueOf(paramInt2));
      return (List)arrayList;
    } 
    Iterator<Hct> iterator = arrayList1.iterator();
    while (iterator.hasNext())
      arrayList.add(Integer.valueOf(((Hct)iterator.next()).toInt())); 
    return (List)arrayList;
  }
  
  private static class ScoredComparator implements Comparator<ScoredHCT> {
    public int compare(Score.ScoredHCT param1ScoredHCT1, Score.ScoredHCT param1ScoredHCT2) {
      return Double.compare(param1ScoredHCT2.score, param1ScoredHCT1.score);
    }
  }
  
  private static class ScoredHCT {
    public final Hct hct;
    
    public final double score;
    
    public ScoredHCT(Hct param1Hct, double param1Double) {
      this.hct = param1Hct;
      this.score = param1Double;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\Score.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */