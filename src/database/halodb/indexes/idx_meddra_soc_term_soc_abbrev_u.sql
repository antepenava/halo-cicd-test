create index halodb.idx_meddra_soc_term_soc_abbrev_u on
    halodb.meddra_soc_term ( upper(soc_abbrev) );


-- sqlcl_snapshot {"hash":"742890d332ee27352de23d08e07a189faab4664a","type":"INDEX","name":"IDX_MEDDRA_SOC_TERM_SOC_ABBREV_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_TERM_SOC_ABBREV_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SOC_ABBREV\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}