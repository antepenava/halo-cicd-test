create index halodb.idx_mpd_sp_link_pi_delete_log_session_id on
    halodb.mpd_sp_link_pi_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"60f1d85655cf9f05466f32be8264e8d586a29e0f","type":"INDEX","name":"IDX_MPD_SP_LINK_PI_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_PI_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_PI_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}