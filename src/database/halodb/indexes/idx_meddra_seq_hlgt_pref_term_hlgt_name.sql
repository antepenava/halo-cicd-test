create index halodb.idx_meddra_seq_hlgt_pref_term_hlgt_name on
    halodb.meddra_seq_hlgt_pref_term (
        hlgt_name
    );


-- sqlcl_snapshot {"hash":"de1f350419f0775525932499a06b166e9968722f","type":"INDEX","name":"IDX_MEDDRA_SEQ_HLGT_PREF_TERM_HLGT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HLGT_PREF_TERM_HLGT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HLGT_PREF_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}