create index halodb.cidx_meddra_seq_low_level_term_llt_name_s on
    halodb.meddra_seq_low_level_term (
        llt_name_simplified
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"1dae9f881dea1997ec8bcd0f9dfc0b3e4f9fdbbd","type":"INDEX","name":"CIDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_NAME_S","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_MEDDRA_SEQ_LOW_LEVEL_TERM_LLT_NAME_S</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_LOW_LEVEL_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LLT_NAME_SIMPLIFIED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}