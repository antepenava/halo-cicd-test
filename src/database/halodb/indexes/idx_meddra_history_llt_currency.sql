create index halodb.idx_meddra_history_llt_currency on
    halodb.meddra_history (
        llt_currency
    );


-- sqlcl_snapshot {"hash":"858398244ec035243e025a361137c17379881676","type":"INDEX","name":"IDX_MEDDRA_HISTORY_LLT_CURRENCY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HISTORY_LLT_CURRENCY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HISTORY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_CURRENCY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}