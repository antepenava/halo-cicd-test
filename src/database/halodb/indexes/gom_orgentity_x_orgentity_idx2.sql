create index halodb.gom_orgentity_x_orgentity_idx2 on
    halodb.gom_orgentity_x_orgentity (
        oxo_orgentity_linked_id
    );


-- sqlcl_snapshot {"hash":"5dd12ba28ed3d448f442d32c67ec3daa3b5a56be","type":"INDEX","name":"GOM_ORGENTITY_X_ORGENTITY_IDX2","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_ORGENTITY_X_ORGENTITY_IDX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_ORGENTITY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OXO_ORGENTITY_LINKED_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}