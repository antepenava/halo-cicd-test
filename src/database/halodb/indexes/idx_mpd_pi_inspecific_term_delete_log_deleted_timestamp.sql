create index halodb.idx_mpd_pi_inspecific_term_delete_log_deleted_timestamp on
    halodb.mpd_pi_inspecific_term_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"fab8660472d1fbff315a9d280f2b076e471eefd5","type":"INDEX","name":"IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_INSPECIFIC_TERM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}