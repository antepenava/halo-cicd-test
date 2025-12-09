create index halodb.idx_mpd_mp_package_delete_log_deleted_rowid on
    halodb.mpd_mp_package_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"002aba523ef53111aa4f70483f905c8890ada4fb","type":"INDEX","name":"IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PACKAGE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}