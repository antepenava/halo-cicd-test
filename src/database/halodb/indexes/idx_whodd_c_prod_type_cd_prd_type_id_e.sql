create index halodb.idx_whodd_c_prod_type_cd_prd_type_id_e on
    halodb.whodd_c_prod_type_cd (
        prd_type_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"801b315cd1dea57f5848a4a1ce696632d3cb5a32","type":"INDEX","name":"IDX_WHODD_C_PROD_TYPE_CD_PRD_TYPE_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PROD_TYPE_CD_PRD_TYPE_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PROD_TYPE_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRD_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}