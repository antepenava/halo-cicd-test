create index halodb.idx_meddra_seq_hlgt_hlt_comp_language_code_u on
    halodb.meddra_seq_hlgt_hlt_comp ( upper(language_code) );


-- sqlcl_snapshot {"hash":"71b5c3d2c0b34e572cdd4d5f808fa986b8bf6fc6","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_HLT_COMP_LANGUAGE_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_HLT_COMP_LANGUAGE_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LANGUAGE_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}