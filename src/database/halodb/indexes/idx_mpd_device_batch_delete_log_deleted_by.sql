create index halodb.idx_mpd_device_batch_delete_log_deleted_by on
    halodb.mpd_device_batch_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"d12b2600dd4b3d3a41b274fc3d4e8c1d43c097e8","type":"INDEX","name":"IDX_MPD_DEVICE_BATCH_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_BATCH_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE_BATCH_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}