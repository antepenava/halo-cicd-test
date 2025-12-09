create index halodb.idx_gom_template_parameters_delete_log_deleted_timestamp on
    halodb.gom_template_parameters_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"f791081f02446701adbb209d1859eb8c2a81eead","type":"INDEX","name":"IDX_GOM_TEMPLATE_PARAMETERS_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_TEMPLATE_PARAMETERS_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_TEMPLATE_PARAMETERS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}