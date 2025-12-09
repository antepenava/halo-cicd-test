create index halodb.idx_mpd_st_pharm_form_delete_log_session_id on
    halodb.mpd_st_pharm_form_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"c969a4929b2b699b497fe6a12dc222c8b15e6b55","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}