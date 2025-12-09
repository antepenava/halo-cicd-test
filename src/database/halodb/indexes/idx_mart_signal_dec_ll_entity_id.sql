create index halodb.idx_mart_signal_dec_ll_entity_id on
    halodb.mart_signal_dec_ll (
        entity_id
    );


-- sqlcl_snapshot {"hash":"11952f3f6c6f215bc7429438e5a110bce75aaf88","type":"INDEX","name":"IDX_MART_SIGNAL_DEC_LL_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_SIGNAL_DEC_LL_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_SIGNAL_DEC_LL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}