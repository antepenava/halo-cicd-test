create index halodb.idx_meddra_soc_term_soc_name on
    halodb.meddra_soc_term (
        soc_name
    );


-- sqlcl_snapshot {"hash":"f143f16c30612f2f55b65683d23df0542c333960","type":"INDEX","name":"IDX_MEDDRA_SOC_TERM_SOC_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_TERM_SOC_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}