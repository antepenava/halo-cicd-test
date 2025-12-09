create index halodb.idx_tlxc_collection_revision on
    halodb.term_level_x_collection (
        collection_revision
    );


-- sqlcl_snapshot {"hash":"03f38436d25372044c9f037eed703288e3a949f5","type":"INDEX","name":"IDX_TLXC_COLLECTION_REVISION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TLXC_COLLECTION_REVISION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TERM_LEVEL_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}