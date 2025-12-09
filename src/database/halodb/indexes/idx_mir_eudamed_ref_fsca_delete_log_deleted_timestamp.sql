create index halodb.idx_mir_eudamed_ref_fsca_delete_log_deleted_timestamp on
    halodb.mir_eudamed_ref_fsca_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"6ae339cb48d6a798c1dac7d416cebd757482f6b2","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_FSCA_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_FSCA_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_FSCA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}