create index halodb.idx_gom_orgentities_delete_log_entity_id on
    halodb.gom_orgentities_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"c2352144882dfd2236cc6e13615e99487d00cc75","type":"INDEX","name":"IDX_GOM_ORGENTITIES_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITIES_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}