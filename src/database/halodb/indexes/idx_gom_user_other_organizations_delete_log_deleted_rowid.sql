create index halodb.idx_gom_user_other_organizations_delete_log_deleted_rowid on
    halodb.gom_user_other_organizations_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"2709fa20e5ed8da80d3a88fc7dd6b1748c71d344","type":"INDEX","name":"IDX_GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_OTHER_ORGANIZATIONS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}