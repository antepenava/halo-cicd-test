create index halodb.idx_tlxc_collection_id on
    halodb.term_level_x_collection (
        collection_id
    );


-- sqlcl_snapshot {"hash":"370dc7e727dbd0b7c894398c074471dfdb165ecd","type":"INDEX","name":"IDX_TLXC_COLLECTION_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TLXC_COLLECTION_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TERM_LEVEL_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}