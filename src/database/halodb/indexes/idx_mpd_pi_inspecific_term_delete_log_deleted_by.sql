create index halodb.idx_mpd_pi_inspecific_term_delete_log_deleted_by on
    halodb.mpd_pi_inspecific_term_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"c054ae1215e23d07634408c118af59c9dfc899be","type":"INDEX","name":"IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_INSPECIFIC_TERM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}