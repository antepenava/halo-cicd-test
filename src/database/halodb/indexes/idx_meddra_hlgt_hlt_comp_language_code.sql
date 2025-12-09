create index halodb.idx_meddra_hlgt_hlt_comp_language_code on
    halodb.meddra_hlgt_hlt_comp (
        language_code
    );


-- sqlcl_snapshot {"hash":"0b7b69d6c9528002b5439fae1f6688a6c6e86780","type":"INDEX","name":"IDX_MEDDRA_HLGT_HLT_COMP_LANGUAGE_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_HLT_COMP_LANGUAGE_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}