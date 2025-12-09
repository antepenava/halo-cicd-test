create index halodb.idx_mir_dev_ukab_cert_num_delete_log_deleted_rowid on
    halodb.mir_dev_ukab_cert_num_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"debadd898bcf9e529c4f0a77a254f18fd2a8a4db","type":"INDEX","name":"IDX_MIR_DEV_UKAB_CERT_NUM_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_UKAB_CERT_NUM_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_CERT_NUM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}