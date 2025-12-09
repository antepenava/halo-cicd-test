create index halodb.idx_gom_user_widgets_delete_log_entity_id on
    halodb.gom_user_widgets_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"67e1285cb759a4f4963f5fe5f94c5c30eec31a59","type":"INDEX","name":"IDX_GOM_USER_WIDGETS_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USER_WIDGETS_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_WIDGETS_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}