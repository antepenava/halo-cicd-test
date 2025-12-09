create index halodb.idx_meddra_seq_soc_term_soc_action_code on
    halodb.meddra_seq_soc_term (
        soc_action_code
    );


-- sqlcl_snapshot {"hash":"74dee017095e5eb343b509ed0f038027c736814c","type":"INDEX","name":"IDX_MEDDRA_SEQ_SOC_TERM_SOC_ACTION_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_SOC_TERM_SOC_ACTION_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_ACTION_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}