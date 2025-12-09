create index halodb.idx_mpd_message_result_delete_log_deleted_rowid on
    halodb.mpd_message_result_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"0d1193ddd217e28a659aa726a5ddeb34bfda75ea","type":"INDEX","name":"IDX_MPD_MESSAGE_RESULT_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MESSAGE_RESULT_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MESSAGE_RESULT_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}