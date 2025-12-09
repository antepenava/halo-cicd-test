create index halodb.idx_imdrf_map_fda_delete_log_deleted_rowid on
    halodb.imdrf_map_fda_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"e862ab5e4f318f57b9b7a1cb69abfbf59d7f2bd8","type":"INDEX","name":"IDX_IMDRF_MAP_FDA_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_MAP_FDA_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_MAP_FDA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}