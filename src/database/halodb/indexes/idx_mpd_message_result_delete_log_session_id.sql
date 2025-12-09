create index halodb.idx_mpd_message_result_delete_log_session_id on
    halodb.mpd_message_result_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"a39e23adf0ed5b0fb0ba0eac6deb94ca862e80da","type":"INDEX","name":"IDX_MPD_MESSAGE_RESULT_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MESSAGE_RESULT_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}