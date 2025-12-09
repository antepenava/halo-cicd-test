create index halodb.idx_mpd_mp_group_delete_log_deleted_by on
    halodb.mpd_mp_group_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"707bc6bd4b11f93f6f94b270bc3fb5a454b5e3c7","type":"INDEX","name":"IDX_MPD_MP_GROUP_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_GROUP_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_GROUP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}