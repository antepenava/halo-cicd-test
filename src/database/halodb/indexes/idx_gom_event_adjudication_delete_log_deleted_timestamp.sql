create index halodb.idx_gom_event_adjudication_delete_log_deleted_timestamp on
    halodb.gom_event_adjudication_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"08dfb655c5aa5f07a60b7afe46e1afa6da84284a","type":"INDEX","name":"IDX_GOM_EVENT_ADJUDICATION_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_ADJUDICATION_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_ADJUDICATION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}