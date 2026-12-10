package antlr;

import java.io.IOException;

/* loaded from: classes2.dex */
public class TokenStreamIOException extends TokenStreamException {

    /* renamed from: io */
    public IOException f207io;

    public TokenStreamIOException(IOException iOException) {
        super(iOException.getMessage());
        this.f207io = iOException;
    }
}
