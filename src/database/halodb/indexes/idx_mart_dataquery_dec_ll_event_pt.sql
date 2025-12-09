create index halodb.idx_mart_dataquery_dec_ll_event_pt on
    halodb.mart_dataquery_dec_ll (
        event_pt
    );


-- sqlcl_snapshot {"hash":"0435dc00e29525033852ecf5b481d9a5230c45b0","type":"INDEX","name":"IDX_MART_DATAQUERY_DEC_LL_EVENT_PT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_DATAQUERY_DEC_LL_EVENT_PT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_DATAQUERY_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>EVENT_PT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}