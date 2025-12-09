create index halodb.idx_mir_dev_nb_id_num_delete_log_deleted_timestamp on
    halodb.mir_dev_nb_id_num_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"8bc0d8e9042636c5b45604bfd25047cd41d6955c","type":"INDEX","name":"IDX_MIR_DEV_NB_ID_NUM_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_NB_ID_NUM_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_NB_ID_NUM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}