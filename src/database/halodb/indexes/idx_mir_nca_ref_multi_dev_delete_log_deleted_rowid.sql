create index halodb.idx_mir_nca_ref_multi_dev_delete_log_deleted_rowid on
    halodb.mir_nca_ref_multi_dev_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"5bb9054a0058e25faa1db794d54617adad7d18c2","type":"INDEX","name":"IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}