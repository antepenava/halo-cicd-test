create index halodb.idx_whodd_c_organization_cd_organization_id_e on
    halodb.whodd_c_organization_cd (
        organization_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"3de824e78e182b9384f302a30e9a6b287ecdfc2f","type":"INDEX","name":"IDX_WHODD_C_ORGANIZATION_CD_ORGANIZATION_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_ORGANIZATION_CD_ORGANIZATION_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_ORGANIZATION_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORGANIZATION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}