create index halodb.idx_meddra_history_meddra_history_id on
    halodb.meddra_history (
        meddra_history_id
    );


-- sqlcl_snapshot {"hash":"a6d8c6a839301c2b175f81c16cd5275e2ecc6ae1","type":"INDEX","name":"IDX_MEDDRA_HISTORY_MEDDRA_HISTORY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HISTORY_MEDDRA_HISTORY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_HISTORY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}