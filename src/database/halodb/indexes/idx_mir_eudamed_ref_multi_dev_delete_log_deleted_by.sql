create index halodb.idx_mir_eudamed_ref_multi_dev_delete_log_deleted_by on
    halodb.mir_eudamed_ref_multi_dev_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"dfedd4c15537898de81bd7dd906ac41f806a5f4c","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}