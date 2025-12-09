create index halodb.idx_gom_orgentity_x_orgentity_entity_id on
    halodb.gom_orgentity_x_orgentity (
        entity_id
    );


-- sqlcl_snapshot {"hash":"6d740e11d608b5c86da79886c0e6c0f91d71d5cd","type":"INDEX","name":"IDX_GOM_ORGENTITY_X_ORGENTITY_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITY_X_ORGENTITY_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_ORGENTITY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}