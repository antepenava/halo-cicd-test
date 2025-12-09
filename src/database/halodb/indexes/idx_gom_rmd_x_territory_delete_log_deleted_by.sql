create index halodb.idx_gom_rmd_x_territory_delete_log_deleted_by on
    halodb.gom_rmd_x_territory_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"2027558a846c6d24be7fc55d733bc9c2697ec087","type":"INDEX","name":"IDX_GOM_RMD_X_TERRITORY_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMD_X_TERRITORY_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMD_X_TERRITORY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}