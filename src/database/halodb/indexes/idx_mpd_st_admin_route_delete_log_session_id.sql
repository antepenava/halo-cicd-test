create index halodb.idx_mpd_st_admin_route_delete_log_session_id on
    halodb.mpd_st_admin_route_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"1c8491d74eb7b05736f21987e0217e290cba3084","type":"INDEX","name":"IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_ADMIN_ROUTE_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_ADMIN_ROUTE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}