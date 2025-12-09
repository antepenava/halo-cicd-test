create index halodb.idx_gmdn_ct_hierarchy_delete_log_deleted_rowid on
    halodb.gmdn_ct_hierarchy_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"2b921b040a2edc1cb2b9f6cb8bc95826c17ec7f4","type":"INDEX","name":"IDX_GMDN_CT_HIERARCHY_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_CT_HIERARCHY_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_CT_HIERARCHY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}