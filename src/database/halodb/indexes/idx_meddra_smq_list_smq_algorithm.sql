create index halodb.idx_meddra_smq_list_smq_algorithm on
    halodb.meddra_smq_list (
        smq_algorithm
    );


-- sqlcl_snapshot {"hash":"a0a1685cc2723f099145f2bdc195032f0ea9305a","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_ALGORITHM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_ALGORITHM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_ALGORITHM</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}