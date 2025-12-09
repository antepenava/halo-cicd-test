create unique index halodb.idx_translations_l_l_len_phrase on
    halodb.translations (
        source_lang,
        target_lang,
        source_phrase_len,
        source_phrase
    );


-- sqlcl_snapshot {"hash":"28c7c6bd3a764592fb89126ac6812e912d4b80f7","type":"INDEX","name":"IDX_TRANSLATIONS_L_L_LEN_PHRASE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TRANSLATIONS_L_L_LEN_PHRASE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TRANSLATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_LANG</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TARGET_LANG</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_PHRASE_LEN</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_PHRASE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}