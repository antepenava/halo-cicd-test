create index halodb.idx_gom_search_configuration_entity_id on
    halodb.gom_search_configuration (
        entity_id
    );


-- sqlcl_snapshot {"hash":"46a52d6673aef4558b53f498552803fe9dda921d","type":"INDEX","name":"IDX_GOM_SEARCH_CONFIGURATION_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_SEARCH_CONFIGURATION_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_SEARCH_CONFIGURATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}