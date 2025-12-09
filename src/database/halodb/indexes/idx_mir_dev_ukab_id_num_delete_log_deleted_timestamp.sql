create index halodb.idx_mir_dev_ukab_id_num_delete_log_deleted_timestamp on
    halodb.mir_dev_ukab_id_num_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"3f931a90c01456b8660c2b49d03d66377c63c831","type":"INDEX","name":"IDX_MIR_DEV_UKAB_ID_NUM_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_UKAB_ID_NUM_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_ID_NUM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}