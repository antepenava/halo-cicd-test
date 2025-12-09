create index halodb.idx_mir_mfr_investigation_delete_log_deleted_timestamp on
    halodb.mir_mfr_investigation_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"46183be5cdf88f326f3f142024f753c4c0a5e4ad","type":"INDEX","name":"IDX_MIR_MFR_INVESTIGATION_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INVESTIGATION_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INVESTIGATION_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}