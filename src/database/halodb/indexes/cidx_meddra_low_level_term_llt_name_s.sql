create index halodb.cidx_meddra_low_level_term_llt_name_s on
    halodb.meddra_low_level_term (
        llt_name_simplified
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"7e7db1c10c097a913952de7b8b7d3123eb294e66","type":"INDEX","name":"CIDX_MEDDRA_LOW_LEVEL_TERM_LLT_NAME_S","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_MEDDRA_LOW_LEVEL_TERM_LLT_NAME_S</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_NAME_SIMPLIFIED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}