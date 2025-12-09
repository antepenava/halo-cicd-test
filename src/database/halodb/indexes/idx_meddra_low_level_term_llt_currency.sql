create index halodb.idx_meddra_low_level_term_llt_currency on
    halodb.meddra_low_level_term (
        llt_currency
    );


-- sqlcl_snapshot {"hash":"d6c5ccb9e84e6708eeb72c19e9af57e3d2f95281","type":"INDEX","name":"IDX_MEDDRA_LOW_LEVEL_TERM_LLT_CURRENCY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_LOW_LEVEL_TERM_LLT_CURRENCY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_CURRENCY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}