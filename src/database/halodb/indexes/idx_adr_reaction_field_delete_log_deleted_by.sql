create index halodb.idx_adr_reaction_field_delete_log_deleted_by on
    halodb.adr_reaction_field_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"833c04b97488a9fd276b4bbaf96741d497d39160","type":"INDEX","name":"IDX_ADR_REACTION_FIELD_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_REACTION_FIELD_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ADR_REACTION_FIELD_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}