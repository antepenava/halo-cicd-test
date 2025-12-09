create index halodb.idx_mir_nca_ref_multi_dev_delete_log_deleted_by on
    halodb.mir_nca_ref_multi_dev_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"653ff8adcd546892a7c99fc590718f4b34a99718","type":"INDEX","name":"IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}