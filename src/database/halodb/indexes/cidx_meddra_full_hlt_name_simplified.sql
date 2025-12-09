create index halodb.cidx_meddra_full_hlt_name_simplified on
    halodb.meddra_full (
        hlt_name_simplified
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"603320444059c9d8728ff6b111b1799a7f3acd9b","type":"INDEX","name":"CIDX_MEDDRA_FULL_HLT_NAME_SIMPLIFIED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_MEDDRA_FULL_HLT_NAME_SIMPLIFIED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLT_NAME_SIMPLIFIED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}