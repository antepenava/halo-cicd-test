create index halodb.idx_meddra_seq_pref_term_pt_soc_code on
    halodb.meddra_seq_pref_term (
        pt_soc_code
    );


-- sqlcl_snapshot {"hash":"d0ddb894fd3d83586358dece8bac110030d85aae","type":"INDEX","name":"IDX_MEDDRA_SEQ_PREF_TERM_PT_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_PREF_TERM_PT_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}