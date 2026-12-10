package antlr;

import java.io.IOException;

/* loaded from: classes2.dex */
public class CharStreamIOException extends CharStreamException {

    /* renamed from: io */
    public IOException f204io;

    public CharStreamIOException(IOException iOException) {
        super(iOException.getMessage());
        this.f204io = iOException;
    }
}
