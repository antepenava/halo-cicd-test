create index halodb.idx_meddra_hierarchy_soc_abbrev_u on
    halodb.meddra_hierarchy ( upper(soc_abbrev) );


-- sqlcl_snapshot {"hash":"156521d7513a9102b4348bda6cdc77d2b5c6ebff","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_SOC_ABBREV_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_SOC_ABBREV_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SOC_ABBREV\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}