create index halodb.idx_gom_event_adjudication_delete_log_pk on
    halodb.gom_event_adjudication_delete_log (
        gom_event_adjudication_id
    );


-- sqlcl_snapshot {"hash":"cd238fcd06b597c564a131a41ba22f3d0b3fe004","type":"INDEX","name":"IDX_GOM_EVENT_ADJUDICATION_DELETE_LOG_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_EVENT_ADJUDICATION_DELETE_LOG_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_EVENT_ADJUDICATION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_EVENT_ADJUDICATION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}