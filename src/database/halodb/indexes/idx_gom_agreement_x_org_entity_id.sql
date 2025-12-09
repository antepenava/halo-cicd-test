create index halodb.idx_gom_agreement_x_org_entity_id on
    halodb.gom_agreement_x_org (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1a0459feef539b9d596e69436ca7c7ebe1eea428","type":"INDEX","name":"IDX_GOM_AGREEMENT_X_ORG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AGREEMENT_X_ORG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AGREEMENT_X_ORG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}