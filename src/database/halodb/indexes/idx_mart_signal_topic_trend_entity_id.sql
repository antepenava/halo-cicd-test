create index halodb.idx_mart_signal_topic_trend_entity_id on
    halodb.mart_signal_topic_trend (
        entity_id
    );


-- sqlcl_snapshot {"hash":"7cb4ab06ed947bd292ecc94215e9a7585ab93afa","type":"INDEX","name":"IDX_MART_SIGNAL_TOPIC_TREND_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_SIGNAL_TOPIC_TREND_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_SIGNAL_TOPIC_TREND</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}