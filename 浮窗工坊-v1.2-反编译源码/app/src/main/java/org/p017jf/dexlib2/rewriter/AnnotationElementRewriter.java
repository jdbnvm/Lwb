package org.p017jf.dexlib2.rewriter;

import org.p017jf.dexlib2.base.BaseAnnotationElement;
import org.p017jf.dexlib2.iface.AnnotationElement;
import org.p017jf.dexlib2.iface.value.EncodedValue;

/* loaded from: classes3.dex */
public class AnnotationElementRewriter implements Rewriter<AnnotationElement> {
    protected final Rewriters rewriters;

    public AnnotationElementRewriter(Rewriters rewriters) {
        this.rewriters = rewriters;
    }

    @Override // org.p017jf.dexlib2.rewriter.Rewriter
    public AnnotationElement rewrite(AnnotationElement annotationElement) {
        return new RewrittenAnnotationElement(annotationElement);
    }

    protected class RewrittenAnnotationElement extends BaseAnnotationElement {
        protected AnnotationElement annotationElement;

        public RewrittenAnnotationElement(AnnotationElement annotationElement) {
            this.annotationElement = annotationElement;
        }

        @Override // org.p017jf.dexlib2.iface.AnnotationElement
        public String getName() {
            return this.annotationElement.getName();
        }

        @Override // org.p017jf.dexlib2.iface.AnnotationElement
        public EncodedValue getValue() {
            return AnnotationElementRewriter.this.rewriters.getEncodedValueRewriter().rewrite(this.annotationElement.getValue());
        }
    }
}
