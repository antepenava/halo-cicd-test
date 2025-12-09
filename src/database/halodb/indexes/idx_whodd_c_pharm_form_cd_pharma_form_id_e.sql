create index halodb.idx_whodd_c_pharm_form_cd_pharma_form_id_e on
    halodb.whodd_c_pharm_form_cd (
        pharma_form_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"122868e65b70a1e9aa2bf818df4745d03ec85eed","type":"INDEX","name":"IDX_WHODD_C_PHARM_FORM_CD_PHARMA_FORM_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PHARM_FORM_CD_PHARMA_FORM_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PHARM_FORM_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PHARMA_FORM_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}