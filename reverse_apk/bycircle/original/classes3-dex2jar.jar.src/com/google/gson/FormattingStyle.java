package com.google.gson;

import java.util.Objects;

public class FormattingStyle {
  public static final FormattingStyle COMPACT = new FormattingStyle("", "", false);
  
  public static final FormattingStyle PRETTY = new FormattingStyle("\n", "  ", true);
  
  private final String indent;
  
  private final String newline;
  
  private final boolean spaceAfterSeparators;
  
  private FormattingStyle(String paramString1, String paramString2, boolean paramBoolean) {
    Objects.requireNonNull(paramString1, "newline == null");
    Objects.requireNonNull(paramString2, "indent == null");
    if (paramString1.matches("[\r\n]*")) {
      if (paramString2.matches("[ \t]*")) {
        this.newline = paramString1;
        this.indent = paramString2;
        this.spaceAfterSeparators = paramBoolean;
        return;
      } 
      throw new IllegalArgumentException("Only combinations of spaces and tabs are allowed in indent.");
    } 
    throw new IllegalArgumentException("Only combinations of \\n and \\r are allowed in newline.");
  }
  
  public String getIndent() {
    return this.indent;
  }
  
  public String getNewline() {
    return this.newline;
  }
  
  public boolean usesSpaceAfterSeparators() {
    return this.spaceAfterSeparators;
  }
  
  public FormattingStyle withIndent(String paramString) {
    return new FormattingStyle(this.newline, paramString, this.spaceAfterSeparators);
  }
  
  public FormattingStyle withNewline(String paramString) {
    return new FormattingStyle(paramString, this.indent, this.spaceAfterSeparators);
  }
  
  public FormattingStyle withSpaceAfterSeparators(boolean paramBoolean) {
    return new FormattingStyle(this.newline, this.indent, paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\FormattingStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */