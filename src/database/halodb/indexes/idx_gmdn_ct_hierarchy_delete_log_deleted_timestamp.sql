create index halodb.idx_gmdn_ct_hierarchy_delete_log_deleted_timestamp on
    halodb.gmdn_ct_hierarchy_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"ccf1c40d90f152247d1747e31360907c1ae69d53","type":"INDEX","name":"IDX_GMDN_CT_HIERARCHY_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_CT_HIERARCHY_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_CT_HIERARCHY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}