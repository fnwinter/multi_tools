package com.google.zxing.oned.rss.expanded.decoders;

import com.google.zxing.common.BitArray;

final class AI01320xDecoder extends AI013x0xDecoder {
  AI01320xDecoder(BitArray paramBitArray) {
    super(paramBitArray);
  }
  
  protected void addWeightCode(StringBuilder paramStringBuilder, int paramInt) {
    if (paramInt < 10000) {
      paramStringBuilder.append("(3202)");
    } else {
      paramStringBuilder.append("(3203)");
    } 
  }
  
  protected int checkWeight(int paramInt) {
    return (paramInt < 10000) ? paramInt : (paramInt - 10000);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\AI01320xDecoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */