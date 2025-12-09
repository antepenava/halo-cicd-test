create index halodb.idx_whodd_c_full_marketing_auth_withdrawal_date_e on
    halodb.whodd_c_full (
        marketing_auth_withdrawal_date,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"e2b6c571aab52dcc96327957ae11f603395a2646","type":"INDEX","name":"IDX_WHODD_C_FULL_MARKETING_AUTH_WITHDRAWAL_DATE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_FULL_MARKETING_AUTH_WITHDRAWAL_DATE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MARKETING_AUTH_WITHDRAWAL_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}