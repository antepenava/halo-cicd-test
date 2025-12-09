create index halodb.idx_whodd_b_substances_cd_cas_number_e on
    halodb.whodd_b_substances_cd (
        cas_number,
        entity_id
    );


-- sqlcl_snapshot {"hash":"7dcf012a5fa817351600c24cf32ed39e3ad6a268","type":"INDEX","name":"IDX_WHODD_B_SUBSTANCES_CD_CAS_NUMBER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_SUBSTANCES_CD_CAS_NUMBER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_SUBSTANCES_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CAS_NUMBER</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}