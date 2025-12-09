create index halodb.idx_meddra_hlgt_pref_term_hlgt_code on
    halodb.meddra_hlgt_pref_term (
        hlgt_code
    );


-- sqlcl_snapshot {"hash":"1b2569a73629f3e61ea7b20236b951b552bb378f","type":"INDEX","name":"IDX_MEDDRA_HLGT_PREF_TERM_HLGT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_PREF_TERM_HLGT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}