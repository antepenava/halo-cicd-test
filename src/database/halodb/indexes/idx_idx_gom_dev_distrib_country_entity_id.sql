create index halodb.idx_idx_gom_dev_distrib_country_entity_id on
    halodb.gom_dev_distrib_country (
        entity_id
    );


-- sqlcl_snapshot {"hash":"b73bed6113b392ad640aba1adfcab43c6bc55b6d","type":"INDEX","name":"IDX_IDX_GOM_DEV_DISTRIB_COUNTRY_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDX_GOM_DEV_DISTRIB_COUNTRY_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_DISTRIB_COUNTRY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}