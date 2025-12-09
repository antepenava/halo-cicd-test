create index halodb.idx_mir_dev_distrib_country_delete_log_entity_id on
    halodb.mir_dev_distrib_country_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"8dc062be80af75fa22abc522923f5c1055bf3828","type":"INDEX","name":"IDX_MIR_DEV_DISTRIB_COUNTRY_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_DISTRIB_COUNTRY_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_DISTRIB_COUNTRY_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}