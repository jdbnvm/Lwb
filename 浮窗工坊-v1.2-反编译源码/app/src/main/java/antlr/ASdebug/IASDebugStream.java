package antlr.ASdebug;

import antlr.Token;

/* loaded from: classes2.dex */
public interface IASDebugStream {
    String getEntireText();

    TokenOffsetInfo getOffsetInfo(Token token);
}
