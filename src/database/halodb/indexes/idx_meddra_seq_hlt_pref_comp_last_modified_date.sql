create index halodb.idx_meddra_seq_hlt_pref_comp_last_modified_date on
    halodb.meddra_seq_hlt_pref_comp (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"e9cab325e386e9ec04bcb1bb8bed7f4b330af3b7","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLT_PREF_COMP_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLT_PREF_COMP_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLT_PREF_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}