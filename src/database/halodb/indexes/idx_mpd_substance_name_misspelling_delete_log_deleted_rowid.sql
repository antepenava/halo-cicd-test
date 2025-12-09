create index halodb.idx_mpd_substance_name_misspelling_delete_log_deleted_rowid on
    halodb.mpd_substance_name_misspelling_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"bea7b5e615c05a448586f4da5e852e13e3b66235","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME_MISSPELLING_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}