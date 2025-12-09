create index halodb.idx_gom_event_adjudication_delete_log_deleted_by on
    halodb.gom_event_adjudication_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"69c3a26d57eb99bae279adb66140d8f46002e833","type":"INDEX","name":"IDX_GOM_EVENT_ADJUDICATION_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_ADJUDICATION_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_ADJUDICATION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}