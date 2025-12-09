create index halodb.idx_meddra_soc_term_soc_abbrev on
    halodb.meddra_soc_term (
        soc_abbrev
    );


-- sqlcl_snapshot {"hash":"56c085acc79e8066f6d2d1bb31ebfc23da62c31c","type":"INDEX","name":"IDX_MEDDRA_SOC_TERM_SOC_ABBREV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_TERM_SOC_ABBREV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_ABBREV</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}