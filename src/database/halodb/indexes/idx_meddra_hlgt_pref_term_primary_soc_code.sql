create index halodb.idx_meddra_hlgt_pref_term_primary_soc_code on
    halodb.meddra_hlgt_pref_term (
        primary_soc_code
    );


-- sqlcl_snapshot {"hash":"c9d48a00c63c965a8041debc49fe3255479e62fd","type":"INDEX","name":"IDX_MEDDRA_HLGT_PREF_TERM_PRIMARY_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_PREF_TERM_PRIMARY_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRIMARY_SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}