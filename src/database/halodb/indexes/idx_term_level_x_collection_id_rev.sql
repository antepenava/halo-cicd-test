create index halodb.idx_term_level_x_collection_id_rev on
    halodb.term_level_x_collection (
        collection_id,
        collection_revision
    );


-- sqlcl_snapshot {"hash":"033c99c094503feca133134a12448ae932806597","type":"INDEX","name":"IDX_TERM_LEVEL_X_COLLECTION_ID_REV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TERM_LEVEL_X_COLLECTION_ID_REV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TERM_LEVEL_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>COLLECTION_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}