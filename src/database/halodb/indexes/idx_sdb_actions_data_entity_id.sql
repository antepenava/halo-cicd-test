create index halodb.idx_sdb_actions_data_entity_id on
    halodb.sdb_actions_data (
        entity_id
    );


-- sqlcl_snapshot {"hash":"cf7a56b73ab54eed1dbfe59ef124056e8895ef97","type":"INDEX","name":"IDX_SDB_ACTIONS_DATA_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_SDB_ACTIONS_DATA_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>SDB_ACTIONS_DATA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}