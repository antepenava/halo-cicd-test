create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_deleted_timestamp on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"69eb736af7befe529c50f3b1cc3d9b909095706a","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}