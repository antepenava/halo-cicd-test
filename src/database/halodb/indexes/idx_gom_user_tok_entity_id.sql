create index halodb.idx_gom_user_tok_entity_id on
    halodb.gom_user_tok (
        entity_id
    );


-- sqlcl_snapshot {"hash":"606e528e73e8a63c8d1095fe5711cc0288d6bc7d","type":"INDEX","name":"IDX_GOM_USER_TOK_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USER_TOK_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_TOK</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}