create index halodb.idx_meddra_seq_hlt_pref_term_primary_soc_code on
    halodb.meddra_seq_hlt_pref_term (
        primary_soc_code
    );


-- sqlcl_snapshot {"hash":"54a9e6b1c77c99f8050436f2aff3d796670516a9","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_TERM_PRIMARY_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_TERM_PRIMARY_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRIMARY_SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}