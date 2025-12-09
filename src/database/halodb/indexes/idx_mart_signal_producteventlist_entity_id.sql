create index halodb.idx_mart_signal_producteventlist_entity_id on
    halodb.mart_signal_producteventlist (
        entity_id
    );


-- sqlcl_snapshot {"hash":"a8d691578051cbe8e29976ee5628615736c90448","type":"INDEX","name":"IDX_MART_SIGNAL_PRODUCTEVENTLIST_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MART_SIGNAL_PRODUCTEVENTLIST_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MART_SIGNAL_PRODUCTEVENTLIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}