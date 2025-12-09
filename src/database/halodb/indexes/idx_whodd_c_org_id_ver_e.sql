create unique index halodb.idx_whodd_c_org_id_ver_e on
    halodb.whodd_c_organization (
        organization_id,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1c579058fbcf860ba1116cc1598a37da55c41e92","type":"INDEX","name":"IDX_WHODD_C_ORG_ID_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_ORG_ID_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_ORGANIZATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORGANIZATION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}