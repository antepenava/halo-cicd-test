create index halodb.idx_mpd_pi_link_mp_delete_log_session_id on
    halodb.mpd_pi_link_mp_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"9c9c14bf929b2a0d652df8be2d1ae104d25beef1","type":"INDEX","name":"IDX_MPD_PI_LINK_MP_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_LINK_MP_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_LINK_MP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}