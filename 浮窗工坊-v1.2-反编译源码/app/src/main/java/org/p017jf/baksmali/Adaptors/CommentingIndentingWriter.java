package org.p017jf.baksmali.Adaptors;

import java.io.IOException;
import java.io.Writer;
import org.p017jf.util.IndentingWriter;

/* loaded from: classes3.dex */
public class CommentingIndentingWriter extends IndentingWriter {
    public CommentingIndentingWriter(Writer writer) {
        super(writer);
    }

    @Override // org.p017jf.util.IndentingWriter
    protected void writeIndent() throws IOException {
        this.writer.write("# ");
        super.writeIndent();
    }
}
