package org.p017jf.dexlib2.rewriter;

import org.p017jf.dexlib2.base.reference.BaseFieldReference;
import org.p017jf.dexlib2.iface.reference.FieldReference;

/* loaded from: classes3.dex */
public class FieldReferenceRewriter implements Rewriter<FieldReference> {
    protected final Rewriters rewriters;

    public FieldReferenceRewriter(Rewriters rewriters) {
        this.rewriters = rewriters;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriter
    public FieldReference rewrite(FieldReference fieldReference) {
        return new RewrittenFieldReference(fieldReference);
    }

    protected class RewrittenFieldReference extends BaseFieldReference {
        protected FieldReference fieldReference;

        public RewrittenFieldReference(FieldReference fieldReference) {
            this.fieldReference = fieldReference;
        }

        @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
        public String getDefiningClass() {
            return FieldReferenceRewriter.this.rewriters.getTypeRewriter().rewrite(this.fieldReference.getDefiningClass());
        }

        @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field, org.p017jf.dexlib2.iface.Member
        public String getName() {
            return this.fieldReference.getName();
        }

        @Override // org.p017jf.dexlib2.iface.reference.FieldReference, org.p017jf.dexlib2.iface.Field
        public String getType() {
            return FieldReferenceRewriter.this.rewriters.getTypeRewriter().rewrite(this.fieldReference.getType());
        }
    }
}
