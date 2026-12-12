package com.google.zxing.oned.rss.expanded;

import com.google.zxing.common.BitArray;
import java.util.List;

final class BitArrayBuilder {
  static BitArray buildBitArray(List<ExpandedPair> paramList) {
    int j = paramList.size() * 2;
    int i = j - 1;
    if (((ExpandedPair)paramList.get(paramList.size() - 1)).getRightChar() == null)
      i = j - 2; 
    BitArray bitArray = new BitArray(i * 12);
    i = 0;
    int k = ((ExpandedPair)paramList.get(0)).getRightChar().getValue();
    for (j = 11; j >= 0; j--) {
      if ((1 << j & k) != 0)
        bitArray.set(i); 
      i++;
    } 
    k = 1;
    while (k < paramList.size()) {
      ExpandedPair expandedPair = paramList.get(k);
      int m = expandedPair.getLeftChar().getValue();
      for (j = 11; j >= 0; j--) {
        if ((1 << j & m) != 0)
          bitArray.set(i); 
        i++;
      } 
      j = i;
      if (expandedPair.getRightChar() != null) {
        int n = expandedPair.getRightChar().getValue();
        m = 11;
        while (true) {
          j = i;
          if (m >= 0) {
            if ((1 << m & n) != 0)
              bitArray.set(i); 
            i++;
            m--;
            continue;
          } 
          break;
        } 
      } 
      k++;
      i = j;
    } 
    return bitArray;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\BitArrayBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */