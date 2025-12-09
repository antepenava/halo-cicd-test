create index halodb.idx_mv_gom_page34_eu_licences_entity_id on
    halodb.mv_gom_page34_eu_licences (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1b3417dbd2a2aa856c5ce9533b9fb55ea717f520","type":"INDEX","name":"IDX_MV_GOM_PAGE34_EU_LICENCES_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MV_GOM_PAGE34_EU_LICENCES_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MV_GOM_PAGE34_EU_LICENCES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}