create index halodb.idx_mv_gom_page161_drug_codes_entity_id on
    halodb.mv_gom_page161_drug_codes (
        entity_id
    );


-- sqlcl_snapshot {"hash":"58fe12bc98d987c430c9c84f7a55854b7e998d75","type":"INDEX","name":"IDX_MV_GOM_PAGE161_DRUG_CODES_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MV_GOM_PAGE161_DRUG_CODES_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MV_GOM_PAGE161_DRUG_CODES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}