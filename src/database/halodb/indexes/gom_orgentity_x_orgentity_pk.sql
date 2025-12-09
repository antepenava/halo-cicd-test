create unique index halodb.gom_orgentity_x_orgentity_pk on
    halodb.gom_orgentity_x_orgentity (
        oxo_id
    );


-- sqlcl_snapshot {"hash":"c454131af3e93f3df21966d9c4d5e76498b6892c","type":"INDEX","name":"GOM_ORGENTITY_X_ORGENTITY_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_ORGENTITY_X_ORGENTITY_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_ORGENTITY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OXO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}