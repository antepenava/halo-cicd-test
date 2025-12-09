create index halodb.idx_meddra_smq_pt_changes_lang_ver on
    halodb.meddra_smq_pt_changes (
        meddra_version,
        language_code
    );


-- sqlcl_snapshot {"hash":"ac759d6d575c0786799896af6908a4b17c26a260","type":"INDEX","name":"IDX_MEDDRA_SMQ_PT_CHANGES_LANG_VER","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_PT_CHANGES_LANG_VER</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_PT_CHANGES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}