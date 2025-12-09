create index halodb.idx_gmdn_x_collection_entity_id on
    halodb.gmdn_x_collection (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f5b3b5ba0fe083403241eeafb0e09e1e0eea4e6e","type":"INDEX","name":"IDX_GMDN_X_COLLECTION_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_X_COLLECTION_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}