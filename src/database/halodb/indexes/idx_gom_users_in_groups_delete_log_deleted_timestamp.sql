create index halodb.idx_gom_users_in_groups_delete_log_deleted_timestamp on
    halodb.gom_users_in_groups_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"a2e348dd3ced6e8cece66ffd3ef2f48d55d1ac06","type":"INDEX","name":"IDX_GOM_USERS_IN_GROUPS_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USERS_IN_GROUPS_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USERS_IN_GROUPS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}