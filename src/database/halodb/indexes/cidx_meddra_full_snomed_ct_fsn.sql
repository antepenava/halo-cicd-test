create index halodb.cidx_meddra_full_snomed_ct_fsn on
    halodb.meddra_full (
        snomed_ct_fsn
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"8908720718db0ce98cb3ef8e2452a63885971b1e","type":"INDEX","name":"CIDX_MEDDRA_FULL_SNOMED_CT_FSN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_MEDDRA_FULL_SNOMED_CT_FSN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SNOMED_CT_FSN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}