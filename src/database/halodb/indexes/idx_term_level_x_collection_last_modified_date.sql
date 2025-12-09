create index halodb.idx_term_level_x_collection_last_modified_date on
    halodb.term_level_x_collection (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"1f4e1f3d76b3867ec9b2e5984426f996e783b0a8","type":"INDEX","name":"IDX_TERM_LEVEL_X_COLLECTION_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TERM_LEVEL_X_COLLECTION_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TERM_LEVEL_X_COLLECTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}