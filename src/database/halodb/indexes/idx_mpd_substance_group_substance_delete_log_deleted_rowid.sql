create index halodb.idx_mpd_substance_group_substance_delete_log_deleted_rowid on
    halodb.mpd_substance_group_substance_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"b5238036800762f29750084df3d4c5f6aa0cf72f","type":"INDEX","name":"IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}