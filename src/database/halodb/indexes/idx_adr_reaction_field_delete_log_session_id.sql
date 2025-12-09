create index halodb.idx_adr_reaction_field_delete_log_session_id on
    halodb.adr_reaction_field_delete_log (
        session_id
    );


-- sqlcl_snapshot {"hash":"93d833cbaee1c37fc77f96b8ec5d43fe1e1ac1f1","type":"INDEX","name":"IDX_ADR_REACTION_FIELD_DELETE_LOG_SESSION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_REACTION_FIELD_DELETE_LOG_SESSION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_REACTION_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SESSION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}