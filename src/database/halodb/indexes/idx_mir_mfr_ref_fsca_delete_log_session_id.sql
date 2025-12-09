create index halodb.idx_mir_mfr_ref_fsca_delete_log_session_id on
    halodb.mir_mfr_ref_fsca_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"9f439fb3e0f642c2090340ec1caf7056b846be01","type":"INDEX","name":"IDX_MIR_MFR_REF_FSCA_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_REF_FSCA_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_REF_FSCA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}