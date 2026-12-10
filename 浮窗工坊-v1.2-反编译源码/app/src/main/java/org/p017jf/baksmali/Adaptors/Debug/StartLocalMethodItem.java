package org.p017jf.baksmali.Adaptors.Debug;

import java.io.IOException;
import org.p017jf.baksmali.Adaptors.ClassDefinition;
import org.p017jf.baksmali.Adaptors.RegisterFormatter;
import org.p017jf.baksmali.formatter.BaksmaliWriter;
import org.p017jf.dexlib2.iface.debug.StartLocal;

/* loaded from: classes3.dex */
public class StartLocalMethodItem extends DebugMethodItem {
    private final ClassDefinition classDef;
    private final RegisterFormatter registerFormatter;
    private final StartLocal startLocal;

    public StartLocalMethodItem(ClassDefinition classDefinition, int i, int i2, RegisterFormatter registerFormatter, StartLocal startLocal) {
        super(i, i2);
        this.classDef = classDefinition;
        this.startLocal = startLocal;
        this.registerFormatter = registerFormatter;
    }

    @Override // org.p017jf.baksmali.Adaptors.MethodItem
    public boolean writeTo(BaksmaliWriter baksmaliWriter) throws IOException {
        baksmaliWriter.write(".local ");
        this.registerFormatter.writeTo(baksmaliWriter, this.startLocal.getRegister());
        String name = this.startLocal.getName();
        String type = this.startLocal.getType();
        String signature = this.startLocal.getSignature();
        if (name == null && type == null && signature == null) {
            return true;
        }
        baksmaliWriter.write(", ");
        LocalFormatter.writeLocal(baksmaliWriter, name, type, signature);
        return true;
    }
}
