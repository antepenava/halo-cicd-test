create index halodb.idx_gom_lv_metadata_delete_log_deleted_timestamp on
    halodb.gom_lv_metadata_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"5aeae33a2614d6a60ba43fb08473104a312bbf93","type":"INDEX","name":"IDX_GOM_LV_METADATA_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_LV_METADATA_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LV_METADATA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}