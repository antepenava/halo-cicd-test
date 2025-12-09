create index halodb.idx_meddra_seq_soc_term_soc_name_u on
    halodb.meddra_seq_soc_term ( upper(soc_name) );


-- sqlcl_snapshot {"hash":"e025ecf7d987301c7ce22b577ae68a4c6d8c2afc","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_TERM_SOC_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_TERM_SOC_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SOC_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}