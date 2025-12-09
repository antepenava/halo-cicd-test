create index halodb.idx_meddra_smq_list_smq_source on
    halodb.meddra_smq_list (
        smq_source
    );


-- sqlcl_snapshot {"hash":"548bba1e57cbdcaf9555888244ec90cc0bc43e46","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_SOURCE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_SOURCE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_SOURCE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}