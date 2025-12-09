create index halodb.idx_gom_collection_x_prd_flat_mr on
    halodb.gom_collection_x_prd_flat (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"fa8de3d9a23749735af4c2fea11ae6978e22bd71","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_FLAT_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_FLAT_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD_FLAT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}