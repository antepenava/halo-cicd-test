create index halodb.idx_meddra_smq_llt_changes_last_modified_date on
    halodb.meddra_smq_llt_changes (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"9378eceee94eb5dba872865a660b987b2e399edc","type":"INDEX","name":"IDX_MEDDRA_SMQ_LLT_CHANGES_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LLT_CHANGES_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LLT_CHANGES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}