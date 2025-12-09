create index halodb.idx_meddra_smq_list_smq_source_u on
    halodb.meddra_smq_list ( upper(smq_source) );


-- sqlcl_snapshot {"hash":"41b148100b86e89278745eadcca1034d25e39435","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_SOURCE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_SOURCE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SMQ_SOURCE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}