create index halodb.idx_mir_fsca_delete_log_deleted_rowid on
    halodb.mir_fsca_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"8a91dbbd9cdd7c901ba4dc6828c8bdb3476f8179","type":"INDEX","name":"IDX_MIR_FSCA_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_FSCA_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_FSCA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}