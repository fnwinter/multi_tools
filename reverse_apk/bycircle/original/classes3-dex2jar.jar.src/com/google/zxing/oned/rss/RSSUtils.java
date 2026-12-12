package com.google.zxing.oned.rss;

public final class RSSUtils {
  private static int combins(int paramInt1, int paramInt2) {
    int n;
    int k = paramInt1 - paramInt2;
    int i = k;
    int j = paramInt2;
    if (k > paramInt2) {
      j = k;
      i = paramInt2;
    } 
    paramInt2 = 1;
    int m = 1;
    k = paramInt1;
    paramInt1 = m;
    while (true) {
      m = paramInt2;
      n = paramInt1;
      if (k > j) {
        n = paramInt2 * k;
        paramInt2 = n;
        m = paramInt1;
        if (paramInt1 <= i) {
          paramInt2 = n / paramInt1;
          m = paramInt1 + 1;
        } 
        k--;
        paramInt1 = m;
        continue;
      } 
      break;
    } 
    while (n <= i) {
      m /= n;
      n++;
    } 
    return m;
  }
  
  public static int getRSSvalue(int[] paramArrayOfint, int paramInt, boolean paramBoolean) {
    int k = paramArrayOfint.length;
    int j = 0;
    int i = 0;
    while (j < k) {
      i += paramArrayOfint[j];
      j++;
    } 
    int i1 = paramArrayOfint.length;
    byte b = 0;
    int n = 0;
    j = 0;
    int m = i;
    while (true) {
      int i2 = i1 - 1;
      if (b < i2) {
        int i3 = 1 << b;
        i = j | i3;
        byte b1 = 1;
        while (b1 < paramArrayOfint[b]) {
          int i5 = m - b1;
          int i6 = i1 - b;
          int i4 = i6 - 2;
          k = combins(i5 - 1, i4);
          j = k;
          if (paramBoolean) {
            j = k;
            if (i == 0) {
              int i7 = i6 - 1;
              j = k;
              if (i5 - i7 >= i7)
                j = k - combins(i5 - i6, i4); 
            } 
          } 
          if (i6 - 1 > 1) {
            k = i5 - i4;
            i4 = 0;
            while (k > paramInt) {
              i4 += combins(i5 - k - 1, i6 - 3);
              k--;
            } 
            k = j - i4 * (i2 - b);
          } else {
            k = j;
            if (i5 > paramInt)
              k = j - 1; 
          } 
          n += k;
          b1++;
          i &= i3 ^ 0xFFFFFFFF;
        } 
        m -= b1;
        b++;
        j = i;
        continue;
      } 
      return n;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\RSSUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */