create index halodb.idx_mpd_st_pharm_form_delete_log_deleted_rowid on
    halodb.mpd_st_pharm_form_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"1d9741e4f2b713a137922ecb8af1885cca9d15af","type":"INDEX","name":"IDX_MPD_ST_PHARM_FORM_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_PHARM_FORM_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_PHARM_FORM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}