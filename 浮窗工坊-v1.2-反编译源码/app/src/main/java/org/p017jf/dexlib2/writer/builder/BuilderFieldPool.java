package org.p017jf.dexlib2.writer.builder;

import java.util.Collection;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import org.p017jf.dexlib2.iface.reference.FieldReference;
import org.p017jf.dexlib2.immutable.reference.ImmutableFieldReference;
import org.p017jf.dexlib2.writer.FieldSection;

/* loaded from: classes3.dex */
public class BuilderFieldPool extends BaseBuilderPool implements FieldSection<BuilderStringReference, BuilderTypeReference, BuilderFieldReference, BuilderField> {
    private final ConcurrentMap<FieldReference, BuilderFieldReference> internedItems;

    public BuilderFieldPool(DexBuilder dexBuilder) {
        super(dexBuilder);
        this.internedItems = new ConcurrentHashMap();
    }

    BuilderFieldReference internField(String str, String str2, String str3) {
        return internField(new ImmutableFieldReference(str, str2, str3));
    }

    public BuilderFieldReference internField(FieldReference fieldReference) {
        BuilderFieldReference builderFieldReference = this.internedItems.get(fieldReference);
        if (builderFieldReference != null) {
            return builderFieldReference;
        }
        BuilderFieldReference builderFieldReference2 = new BuilderFieldReference(((BuilderTypePool) this.dexBuilder.typeSection).internType(fieldReference.getDefiningClass()), ((BuilderStringPool) this.dexBuilder.stringSection).internString(fieldReference.getName()), ((BuilderTypePool) this.dexBuilder.typeSection).internType(fieldReference.getType()));
        BuilderFieldReference putIfAbsent = this.internedItems.putIfAbsent(builderFieldReference2, builderFieldReference2);
        return putIfAbsent == null ? builderFieldReference2 : putIfAbsent;
    }

    @Override // org.p017jf.dexlib2.writer.FieldSection
    public BuilderTypeReference getDefiningClass(BuilderFieldReference builderFieldReference) {
        return builderFieldReference.definingClass;
    }

    @Override // org.p017jf.dexlib2.writer.FieldSection
    public BuilderTypeReference getFieldType(BuilderFieldReference builderFieldReference) {
        return builderFieldReference.fieldType;
    }

    @Override // org.p017jf.dexlib2.writer.FieldSection
    public BuilderStringReference getName(BuilderFieldReference builderFieldReference) {
        return builderFieldReference.name;
    }

    @Override // org.p017jf.dexlib2.writer.FieldSection
    public int getFieldIndex(BuilderField builderField) {
        return builderField.fieldReference.getIndex();
    }

    @Override // org.p017jf.dexlib2.writer.IndexSection
    public int getItemIndex(BuilderFieldReference builderFieldReference) {
        return builderFieldReference.index;
    }

    @Override // org.p017jf.dexlib2.writer.IndexSection
    public Collection<? extends Map.Entry<? extends BuilderFieldReference, Integer>> getItems() {
        return new BuilderMapEntryCollection<BuilderFieldReference>(this.internedItems.values()) { // from class: org.jf.dexlib2.writer.builder.BuilderFieldPool.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // org.p017jf.dexlib2.writer.builder.BuilderMapEntryCollection
            public int getValue(BuilderFieldReference builderFieldReference) {
                return builderFieldReference.index;
            }

            /* JADX INFO: Access modifiers changed from: protected */
            @Override // org.p017jf.dexlib2.writer.builder.BuilderMapEntryCollection
            public int setValue(BuilderFieldReference builderFieldReference, int i) {
                int i2 = builderFieldReference.index;
                builderFieldReference.index = i;
                return i2;
            }
        };
    }

    @Override // org.p017jf.dexlib2.writer.IndexSection
    public int getItemCount() {
        return this.internedItems.size();
    }
}
