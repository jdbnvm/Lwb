package org.p017jf.dexlib2.rewriter;

/* loaded from: classes3.dex */
public class TypeRewriter implements Rewriter<String> {
    protected String rewriteUnwrappedType(String str) {
        return str;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriter
    public String rewrite(String str) {
        if (str.length() > 0 && str.charAt(0) == '[') {
            int i = 0;
            while (str.charAt(i) == '[') {
                i++;
            }
            String substring = str.substring(i);
            String rewriteUnwrappedType = rewriteUnwrappedType(substring);
            return substring != rewriteUnwrappedType ? new StringBuilder(rewriteUnwrappedType.length() + i).append((CharSequence) str, 0, i).append(rewriteUnwrappedType).toString() : str;
        }
        return rewriteUnwrappedType(str);
    }
}
