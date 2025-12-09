create index halodb.idx_gom_user_other_organizations_delete_log_deleted_by on
    halodb.gom_user_other_organizations_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"d4f263248c07782295d7b154c6c1d8c0cd01c04c","type":"INDEX","name":"IDX_GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}