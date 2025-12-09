create index halodb.idx_meddra_serious_terms_term_lvl_lang_entity on
    halodb.meddra_serious_terms (
        term,
        term_level,
        language_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2d2ccaf3729e2798a1091bbd534e804a7ad2b08d","type":"INDEX","name":"IDX_MEDDRA_SERIOUS_TERMS_TERM_LVL_LANG_ENTITY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SERIOUS_TERMS_TERM_LVL_LANG_ENTITY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SERIOUS_TERMS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TERM_LEVEL</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}