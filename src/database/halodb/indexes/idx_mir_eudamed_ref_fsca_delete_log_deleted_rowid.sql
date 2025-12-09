create index halodb.idx_mir_eudamed_ref_fsca_delete_log_deleted_rowid on
    halodb.mir_eudamed_ref_fsca_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"64052914d63b2445725d7d8c79d27909e823df88","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_FSCA_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_FSCA_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_FSCA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}