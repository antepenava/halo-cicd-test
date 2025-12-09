create index halodb.idx_meddra_soc_term_soc_code on
    halodb.meddra_soc_term (
        soc_code
    );


-- sqlcl_snapshot {"hash":"2d5c8fdb1422216f09d7c426827a75df39afe638","type":"INDEX","name":"IDX_MEDDRA_SOC_TERM_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_TERM_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}