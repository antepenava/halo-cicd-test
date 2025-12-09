create index halodb.idx_gom_collection_x_prd_col_master_id on
    halodb.gom_collection_x_prd (
        master_id,
        revision,
        member_collection_master_id
    );


-- sqlcl_snapshot {"hash":"ebdd9ccd0c4b606b1dca98d4b853ace8e1b66c78","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_COL_MASTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_COL_MASTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MEMBER_COLLECTION_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}