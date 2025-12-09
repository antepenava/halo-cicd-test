create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_deleted_rowid on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"a39e5bac6730d6fb9e1ac98d0cde10023c7170df","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}