create index halodb.idx_mpd_pi_inspecific_term_delete_log_deleted_rowid on
    halodb.mpd_pi_inspecific_term_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"2250ac056185c41b1ef8ae5ad09ed1f3b152381a","type":"INDEX","name":"IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_INSPECIFIC_TERM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}