create index halodb.idx_mir_psr_id_delete_log_deleted_rowid on
    halodb.mir_psr_id_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"7b5381b874faf16daf9512f136a0bf7242059154","type":"INDEX","name":"IDX_MIR_PSR_ID_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PSR_ID_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PSR_ID_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}