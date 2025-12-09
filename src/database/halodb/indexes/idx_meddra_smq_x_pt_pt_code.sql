create index halodb.idx_meddra_smq_x_pt_pt_code on
    halodb.meddra_smq_x_pt (
        pt_code
    );


-- sqlcl_snapshot {"hash":"2c2423a257709066c01759c418c8b325a7d16d15","type":"INDEX","name":"IDX_MEDDRA_SMQ_X_PT_PT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SMQ_X_PT_PT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SMQ_X_PT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}