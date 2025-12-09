create index halodb.idx_adr_reaction_field_delete_log_deleted_timestamp on
    halodb.adr_reaction_field_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"9b7084e86819fb05c5b4ef9d45afb40e3d340e4d","type":"INDEX","name":"IDX_ADR_REACTION_FIELD_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_REACTION_FIELD_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_REACTION_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}