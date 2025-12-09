create unique index halodb.gom_user_other_organizations_pk on
    halodb.gom_user_other_organizations (
        id
    );


-- sqlcl_snapshot {"hash":"a7c67176fbf0ae4bced6aa703e82cbe5a923ea96","type":"INDEX","name":"GOM_USER_OTHER_ORGANIZATIONS_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_USER_OTHER_ORGANIZATIONS_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_OTHER_ORGANIZATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}