package com.google.zxing.oned.rss.expanded.decoders;

final class BlockParsedResult {
  private final DecodedInformation decodedInformation;
  
  private final boolean finished;
  
  BlockParsedResult() {
    this(null, false);
  }
  
  BlockParsedResult(DecodedInformation paramDecodedInformation, boolean paramBoolean) {
    this.finished = paramBoolean;
    this.decodedInformation = paramDecodedInformation;
  }
  
  DecodedInformation getDecodedInformation() {
    return this.decodedInformation;
  }
  
  boolean isFinished() {
    return this.finished;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\BlockParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */