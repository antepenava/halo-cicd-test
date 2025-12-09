create index halodb.idx_meddra_soc_term_language_code_u on
    halodb.meddra_soc_term ( upper(language_code) );


-- sqlcl_snapshot {"hash":"af20a65f9ff83f2035c68c0c5e249ef95ca156a3","type":"INDEX","name":"IDX_MEDDRA_SOC_TERM_LANGUAGE_CODE_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_TERM_LANGUAGE_CODE_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"LANGUAGE_CODE\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}