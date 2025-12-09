create index halodb.idx_mpd_substance_name_misspelling_delete_log_session_id on
    halodb.mpd_substance_name_misspelling_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"c25f3bc56bdeb42f8c7426aa2a81c3012da30566","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}