create index halodb.idx_meddra_hierarchy_soc_name_u on
    halodb.meddra_hierarchy ( upper(soc_name) );


-- sqlcl_snapshot {"hash":"d1215d4c5a784000b2f0ccf0dfa54b391b49ab95","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_SOC_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_SOC_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SOC_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}