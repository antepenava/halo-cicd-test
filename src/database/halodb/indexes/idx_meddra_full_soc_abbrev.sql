create index halodb.idx_meddra_full_soc_abbrev on
    halodb.meddra_full (
        soc_abbrev
    );


-- sqlcl_snapshot {"hash":"cf2f66ddc1999c53297d4d0ea6a6b94410ce516f","type":"INDEX","name":"IDX_MEDDRA_FULL_SOC_ABBREV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_SOC_ABBREV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_ABBREV</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}