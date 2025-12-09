create index halodb.idx_mir_device_class_ivdr_delete_log_deleted_by on
    halodb.mir_device_class_ivdr_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"993c93a5ba239b434f4ca4df85fc8798b85ddfe7","type":"INDEX","name":"IDX_MIR_DEVICE_CLASS_IVDR_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_CLASS_IVDR_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_CLASS_IVDR_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}