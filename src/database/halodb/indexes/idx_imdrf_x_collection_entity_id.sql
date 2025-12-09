create index halodb.idx_imdrf_x_collection_entity_id on
    halodb.imdrf_x_collection (
        entity_id
    );


-- sqlcl_snapshot {"hash":"775048e0c1bccb2130f332b58170e7fdf1dbf61e","type":"INDEX","name":"IDX_IMDRF_X_COLLECTION_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMDRF_X_COLLECTION_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMDRF_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}