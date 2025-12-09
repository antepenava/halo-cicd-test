create index halodb.idx_meddra_low_level_term_last_modified_date on
    halodb.meddra_low_level_term (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"e9de81711defaf6cf9df4075f7ee45cb75502655","type":"INDEX","name":"IDX_MEDDRA_LOW_LEVEL_TERM_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_LOW_LEVEL_TERM_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}