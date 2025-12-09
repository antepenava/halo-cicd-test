create index halodb.gom_orgentity_x_orgentity_idx1 on
    halodb.gom_orgentity_x_orgentity (
        oxo_orgentity_id,
        oxo_orgentity_revision
    );


-- sqlcl_snapshot {"hash":"32bf029f4847c38a434093c379272e10bd1e02bf","type":"INDEX","name":"GOM_ORGENTITY_X_ORGENTITY_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_ORGENTITY_X_ORGENTITY_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_ORGENTITY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>OXO_ORGENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OXO_ORGENTITY_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}