package com.reandroid.dex.smali.model;

import com.reandroid.common.Origin;
import com.reandroid.dex.key.MethodKey;
import com.reandroid.dex.smali.SmaliReader;
import java.io.IOException;

/* loaded from: classes2.dex */
public class SmaliCode extends Smali {
    @Override // com.reandroid.dex.smali.SmaliParser
    public void parse(SmaliReader smaliReader) throws IOException {
    }

    public SmaliCodeSet getCodeSet() {
        return (SmaliCodeSet) getParentInstance(SmaliCodeSet.class);
    }

    public String buildOrigin() {
        MethodKey key;
        StringBuilder sb = new StringBuilder();
        Origin origin = getOrigin();
        if (origin != null) {
            sb.append('\n');
            sb.append(origin);
        } else {
            SmaliMethod smaliMethod = (SmaliMethod) getParentInstance(SmaliMethod.class);
            if (smaliMethod != null && (key = smaliMethod.getKey()) != null) {
                sb.append(" on method: ");
                sb.append(key);
            }
        }
        return sb.toString();
    }
}
