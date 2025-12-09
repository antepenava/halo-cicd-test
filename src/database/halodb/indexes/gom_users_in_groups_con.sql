create unique index halodb.gom_users_in_groups_con on
    halodb.gom_users_in_groups (
        users_in_groups_user_id,
        users_in_groups_usergroup_id,
        users_in_groups_territory,
        entity_id
    );


-- sqlcl_snapshot {"hash":"eafa1321b70371c96f848fc5365954391810f945","type":"INDEX","name":"GOM_USERS_IN_GROUPS_CON","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_USERS_IN_GROUPS_CON</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USERS_IN_GROUPS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USERS_IN_GROUPS_USER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>USERS_IN_GROUPS_USERGROUP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>USERS_IN_GROUPS_TERRITORY</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}