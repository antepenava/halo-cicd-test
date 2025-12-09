create index halodb.idx_meddra_smq_list_smq_code on
    halodb.meddra_smq_list (
        smq_code
    );


-- sqlcl_snapshot {"hash":"797a22f150c8860161bd6658a3820a12adc27bad","type":"INDEX","name":"IDX_MEDDRA_SMQ_LIST_SMQ_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_LIST_SMQ_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}