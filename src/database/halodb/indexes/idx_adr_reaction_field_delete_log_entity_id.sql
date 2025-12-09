create index halodb.idx_adr_reaction_field_delete_log_entity_id on
    halodb.adr_reaction_field_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"54e3b5b013d7ae8b4fcb5085bee8e591ca0ecca9","type":"INDEX","name":"IDX_ADR_REACTION_FIELD_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_REACTION_FIELD_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_REACTION_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}