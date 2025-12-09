create index halodb.idx_gom_rca_capa_delete_log_entity_id on
    halodb.gom_rca_capa_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"4759f87923883656b4c76c8232cc1758403f5dd9","type":"INDEX","name":"IDX_GOM_RCA_CAPA_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RCA_CAPA_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RCA_CAPA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}