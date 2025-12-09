create index halodb.idx_whodd_c_full_pharm_form_tokens_e on
    halodb.whodd_c_full (
        pharm_form_tokens,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"006a14464cd0c94fd03404f28873e17963525416","type":"INDEX","name":"IDX_WHODD_C_FULL_PHARM_FORM_TOKENS_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_FULL_PHARM_FORM_TOKENS_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARM_FORM_TOKENS</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}