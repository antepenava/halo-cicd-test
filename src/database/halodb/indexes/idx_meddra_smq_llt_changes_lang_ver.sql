create index halodb.idx_meddra_smq_llt_changes_lang_ver on
    halodb.meddra_smq_llt_changes (
        meddra_version,
        language_code
    );


-- sqlcl_snapshot {"hash":"934e81041c3d7822e1b4f8bd0b6b2f4a51994f59","type":"INDEX","name":"IDX_MEDDRA_SMQ_LLT_CHANGES_LANG_VER","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LLT_CHANGES_LANG_VER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LLT_CHANGES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}