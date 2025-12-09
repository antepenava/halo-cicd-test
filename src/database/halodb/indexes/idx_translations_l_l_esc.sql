create unique index halodb.idx_translations_l_l_esc on
    halodb.translations (
        source_lang,
        target_lang,
        source_phrase_esc
    );


-- sqlcl_snapshot {"hash":"677c3f7775c702f3f2f9de52bf4375cc76120966","type":"INDEX","name":"IDX_TRANSLATIONS_L_L_ESC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TRANSLATIONS_L_L_ESC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TRANSLATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_LANG</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TARGET_LANG</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SOURCE_PHRASE_ESC</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}