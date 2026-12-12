package com.liulishuo.okdownload.core.cause;

public enum ResumeFailedCause {
  CONTENT_LENGTH_CHANGED, FILE_NOT_EXIST, INFO_DIRTY, OUTPUT_STREAM_NOT_SUPPORT, RESPONSE_CREATED_RANGE_NOT_FROM_0, RESPONSE_ETAG_CHANGED, RESPONSE_PRECONDITION_FAILED, RESPONSE_RESET_RANGE_NOT_FROM_0;
  
  private static final ResumeFailedCause[] $VALUES;
  
  static {
    ResumeFailedCause resumeFailedCause1 = new ResumeFailedCause("INFO_DIRTY", 0);
    INFO_DIRTY = resumeFailedCause1;
    ResumeFailedCause resumeFailedCause5 = new ResumeFailedCause("FILE_NOT_EXIST", 1);
    FILE_NOT_EXIST = resumeFailedCause5;
    ResumeFailedCause resumeFailedCause4 = new ResumeFailedCause("OUTPUT_STREAM_NOT_SUPPORT", 2);
    OUTPUT_STREAM_NOT_SUPPORT = resumeFailedCause4;
    ResumeFailedCause resumeFailedCause2 = new ResumeFailedCause("RESPONSE_ETAG_CHANGED", 3);
    RESPONSE_ETAG_CHANGED = resumeFailedCause2;
    ResumeFailedCause resumeFailedCause7 = new ResumeFailedCause("RESPONSE_PRECONDITION_FAILED", 4);
    RESPONSE_PRECONDITION_FAILED = resumeFailedCause7;
    ResumeFailedCause resumeFailedCause3 = new ResumeFailedCause("RESPONSE_CREATED_RANGE_NOT_FROM_0", 5);
    RESPONSE_CREATED_RANGE_NOT_FROM_0 = resumeFailedCause3;
    ResumeFailedCause resumeFailedCause6 = new ResumeFailedCause("RESPONSE_RESET_RANGE_NOT_FROM_0", 6);
    RESPONSE_RESET_RANGE_NOT_FROM_0 = resumeFailedCause6;
    ResumeFailedCause resumeFailedCause8 = new ResumeFailedCause("CONTENT_LENGTH_CHANGED", 7);
    CONTENT_LENGTH_CHANGED = resumeFailedCause8;
    $VALUES = new ResumeFailedCause[] { resumeFailedCause1, resumeFailedCause5, resumeFailedCause4, resumeFailedCause2, resumeFailedCause7, resumeFailedCause3, resumeFailedCause6, resumeFailedCause8 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\cause\ResumeFailedCause.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */