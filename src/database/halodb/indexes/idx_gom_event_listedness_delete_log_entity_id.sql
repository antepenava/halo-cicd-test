create index halodb.idx_gom_event_listedness_delete_log_entity_id on
    halodb.gom_event_listedness_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"13319174dd0d44d70fc3de6c97a18622ab699f4c","type":"INDEX","name":"IDX_GOM_EVENT_LISTEDNESS_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_LISTEDNESS_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_LISTEDNESS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}