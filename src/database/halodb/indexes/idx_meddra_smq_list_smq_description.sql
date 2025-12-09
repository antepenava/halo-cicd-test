create index halodb.idx_meddra_smq_list_smq_description on
    halodb.meddra_smq_list (
        smq_description
    );


-- sqlcl_snapshot {"hash":"4a6052f0be5ef590b5aec663a2e92e10bb996828","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_DESCRIPTION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_DESCRIPTION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_DESCRIPTION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}