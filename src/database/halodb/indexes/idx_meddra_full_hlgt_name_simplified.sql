create index halodb.idx_meddra_full_hlgt_name_simplified on
    halodb.meddra_full (
        hlgt_name_simplified
    );


-- sqlcl_snapshot {"hash":"cd09055297094f6843e2456b08babf05c510cb45","type":"INDEX","name":"IDX_MEDDRA_FULL_HLGT_NAME_SIMPLIFIED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_HLGT_NAME_SIMPLIFIED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_NAME_SIMPLIFIED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}