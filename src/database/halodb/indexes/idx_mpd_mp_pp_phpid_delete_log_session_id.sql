create index halodb.idx_mpd_mp_pp_phpid_delete_log_session_id on
    halodb.mpd_mp_pp_phpid_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"151971cc9ad0ef78d9b7f948163c24710d7a2d70","type":"INDEX","name":"IDX_MPD_MP_PP_PHPID_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_PHPID_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}