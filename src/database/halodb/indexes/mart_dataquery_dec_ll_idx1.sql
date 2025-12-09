create index halodb.mart_dataquery_dec_ll_idx1 on
    halodb.mart_dataquery_dec_ll (
        run_master_id,
        run_revision
    );


-- sqlcl_snapshot {"hash":"92e899302feadfebf2ac93628703c619a701ef44","type":"INDEX","name":"MART_DATAQUERY_DEC_LL_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>MART_DATAQUERY_DEC_LL_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RUN_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RUN_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}