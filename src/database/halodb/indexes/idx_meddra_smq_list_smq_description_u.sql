create index halodb.idx_meddra_smq_list_smq_description_u on
    halodb.meddra_smq_list ( upper(smq_description) );


-- sqlcl_snapshot {"hash":"0fe6f828c0c8e72a22f7d5696b544746c318bb19","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_DESCRIPTION_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_DESCRIPTION_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SMQ_DESCRIPTION\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}