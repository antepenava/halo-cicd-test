create index halodb.idx_meddra_smq_config_smq_name_u on
    halodb.meddra_smq_config ( upper(smq_name) );


-- sqlcl_snapshot {"hash":"0037c246a5f10363ad9afabd80f2ead4b9a84990","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONFIG_SMQ_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONFIG_SMQ_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONFIG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SMQ_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}