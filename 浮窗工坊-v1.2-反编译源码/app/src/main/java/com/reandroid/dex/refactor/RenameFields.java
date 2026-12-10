package com.reandroid.dex.refactor;

import com.reandroid.dex.key.FieldKey;
import com.reandroid.dex.key.KeyPair;
import com.reandroid.dex.model.DexClassRepository;
import com.reandroid.dex.p012id.FieldId;
import com.reandroid.dex.sections.SectionType;
import com.reandroid.dex.smali.SmaliDirective;
import com.reandroid.utils.collection.ArrayCollection;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
public class RenameFields extends Rename<FieldKey> {
    public void add(DexClassRepository dexClassRepository, FieldKey fieldKey, String str) {
        add(dexClassRepository, fieldKey, fieldKey.changeName(str));
    }

    @Override // com.reandroid.dex.refactor.Rename
    public void add(DexClassRepository dexClassRepository, KeyPair<FieldKey, FieldKey> keyPair) {
        if (!keyPair.isValid() || isLocked(keyPair)) {
            return;
        }
        FieldKey first = keyPair.getFirst();
        FieldKey second = keyPair.getSecond();
        if (first.getType().equals(second.getType())) {
            if (containsDeclaration(dexClassRepository, second)) {
                lock(keyPair);
                return;
            }
            ArrayCollection arrayCollection = new ArrayCollection();
            arrayCollection.add(keyPair);
            Iterator<FieldKey> findEquivalentFields = dexClassRepository.findEquivalentFields(first);
            while (true) {
                if (!findEquivalentFields.hasNext()) {
                    break;
                }
                FieldKey next = findEquivalentFields.next();
                KeyPair<?, ?> keyPair2 = new KeyPair<>(next, next.changeName(second.getName()));
                if (isLocked(keyPair2)) {
                    lockAll(arrayCollection);
                    arrayCollection.clear();
                    break;
                }
                arrayCollection.add(keyPair2);
            }
            addAll(arrayCollection);
        }
    }

    @Override // com.reandroid.dex.refactor.Rename
    public int apply(DexClassRepository dexClassRepository) {
        if (isEmpty()) {
            return 0;
        }
        return applyToFieldIds(dexClassRepository, toList());
    }

    private int applyToFieldIds(DexClassRepository dexClassRepository, List<KeyPair<FieldKey, FieldKey>> list) {
        int i = 0;
        for (KeyPair<FieldKey, FieldKey> keyPair : list) {
            FieldKey first = keyPair.getFirst();
            FieldKey second = keyPair.getSecond();
            Iterator items = dexClassRepository.getItems(SectionType.FIELD_ID, first);
            while (items.hasNext()) {
                ((FieldId) items.next()).setKey(second);
                i++;
            }
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.reandroid.dex.refactor.Rename
    public boolean containsDeclaration(DexClassRepository dexClassRepository, FieldKey fieldKey) {
        return dexClassRepository.getDeclaredField(fieldKey, true) != null;
    }

    @Override // com.reandroid.dex.refactor.Rename
    public SmaliDirective getSmaliDirective() {
        return SmaliDirective.FIELD;
    }
}
