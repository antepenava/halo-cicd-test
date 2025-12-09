create index halodb.idx_gom_collection_x_prd_flat_fk_x_prd_id on
    halodb.gom_collection_x_prd_flat (
        gom_collection_x_prd_id
    );


-- sqlcl_snapshot {"hash":"0a9f8a6752b6f39d65a604f61804df5910a90cf0","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_FLAT_FK_X_PRD_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_FLAT_FK_X_PRD_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD_FLAT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_COLLECTION_X_PRD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}