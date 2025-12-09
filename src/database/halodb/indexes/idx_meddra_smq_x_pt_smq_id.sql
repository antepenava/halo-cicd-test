create index halodb.idx_meddra_smq_x_pt_smq_id on
    halodb.meddra_smq_x_pt (
        smq_id
    );


-- sqlcl_snapshot {"hash":"758a7cdc439627404bea76eac1886796f305d880","type":"INDEX","name":"IDX_MEDDRA_SMQ_X_PT_SMQ_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_X_PT_SMQ_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_X_PT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SMQ_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}