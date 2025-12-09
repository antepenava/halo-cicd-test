create index halodb.idx_gom_template_parameters_delete_log_deleted_rowid on
    halodb.gom_template_parameters_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"b085b8633acbd62fd7fb84687117b77d7b6d36b0","type":"INDEX","name":"IDX_GOM_TEMPLATE_PARAMETERS_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_TEMPLATE_PARAMETERS_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_TEMPLATE_PARAMETERS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}