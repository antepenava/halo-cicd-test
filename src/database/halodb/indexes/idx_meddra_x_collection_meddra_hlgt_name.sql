create index halodb.idx_meddra_x_collection_meddra_hlgt_name on
    halodb.meddra_x_collection (
        meddra_hlgt_name
    );


-- sqlcl_snapshot {"hash":"381bbd0c1f254db246824dc0fd499fdd2ced464d","type":"INDEX","name":"IDX_MEDDRA_X_COLLECTION_MEDDRA_HLGT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_X_COLLECTION_MEDDRA_HLGT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_HLGT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}