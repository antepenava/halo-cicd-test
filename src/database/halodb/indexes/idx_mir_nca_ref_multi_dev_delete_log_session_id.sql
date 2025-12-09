create index halodb.idx_mir_nca_ref_multi_dev_delete_log_session_id on
    halodb.mir_nca_ref_multi_dev_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"bfb847184e2c2d43a334577a073567b21c84a1d0","type":"INDEX","name":"IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}