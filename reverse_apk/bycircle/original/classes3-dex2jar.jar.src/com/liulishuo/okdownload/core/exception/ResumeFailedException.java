package com.liulishuo.okdownload.core.exception;

import com.liulishuo.okdownload.core.cause.ResumeFailedCause;
import java.io.IOException;

public class ResumeFailedException extends IOException {
  private final ResumeFailedCause resumeFailedCause;
  
  public ResumeFailedException(ResumeFailedCause paramResumeFailedCause) {
    super("Resume failed because of " + paramResumeFailedCause);
    this.resumeFailedCause = paramResumeFailedCause;
  }
  
  public ResumeFailedCause getResumeFailedCause() {
    return this.resumeFailedCause;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\exception\ResumeFailedException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */