create index halodb.idx_gom_capa_x_group_delete_log_deleted_by on
    halodb.gom_capa_x_group_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"828bcc57255d644825f7964cd7340d8d4d75633e","type":"INDEX","name":"IDX_GOM_CAPA_X_GROUP_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_CAPA_X_GROUP_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_CAPA_X_GROUP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}