create index halodb.idx_whodd_b_ingredients_cd_cas_number_e on
    halodb.whodd_b_ingredients_cd (
        cas_number,
        entity_id
    );


-- sqlcl_snapshot {"hash":"eb1b28fe38b995a796e96dc4c720a30a2a80a51e","type":"INDEX","name":"IDX_WHODD_B_INGREDIENTS_CD_CAS_NUMBER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_INGREDIENTS_CD_CAS_NUMBER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_INGREDIENTS_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CAS_NUMBER</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}