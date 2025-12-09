create index halodb.idx_meddra_hlgt_hlt_comp_language_code_u on
    halodb.meddra_hlgt_hlt_comp ( upper(language_code) );


-- sqlcl_snapshot {"hash":"bea5a1c19fe2d5ea6e7d6e92802e189696766179","type":"INDEX","name":"IDX_MEDDRA_HLGT_HLT_COMP_LANGUAGE_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_HLT_COMP_LANGUAGE_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LANGUAGE_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}