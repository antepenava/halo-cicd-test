create index halodb.idx_mpd_sp_link_mp_pp_delete_log_session_id on
    halodb.mpd_sp_link_mp_pp_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"b940fc0555ddcf6ff132f18b107d8f1c422b36aa","type":"INDEX","name":"IDX_MPD_SP_LINK_MP_PP_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_MP_PP_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_MP_PP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}