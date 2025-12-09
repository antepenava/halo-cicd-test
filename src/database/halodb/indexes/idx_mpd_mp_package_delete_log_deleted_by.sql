create index halodb.idx_mpd_mp_package_delete_log_deleted_by on
    halodb.mpd_mp_package_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"249b26ed5ba38c1c6bc01529a826afb4cd9a6f0e","type":"INDEX","name":"IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PACKAGE_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PACKAGE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}