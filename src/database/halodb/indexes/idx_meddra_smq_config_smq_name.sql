create index halodb.idx_meddra_smq_config_smq_name on
    halodb.meddra_smq_config (
        smq_name
    );


-- sqlcl_snapshot {"hash":"8848b3e0126c7d1df4a9a5a0070c31d1aebf4b20","type":"INDEX","name":"IDX_MEDDRA_SMQ_CONFIG_SMQ_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_CONFIG_SMQ_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_CONFIG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}