create index halodb.idx_meddra_full_all_names_simplified on
    halodb.meddra_full (
        all_names_simplified
    );


-- sqlcl_snapshot {"hash":"b4932fd80b102abed5809367c52d67823efd83bc","type":"INDEX","name":"IDX_MEDDRA_FULL_ALL_NAMES_SIMPLIFIED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_ALL_NAMES_SIMPLIFIED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ALL_NAMES_SIMPLIFIED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}