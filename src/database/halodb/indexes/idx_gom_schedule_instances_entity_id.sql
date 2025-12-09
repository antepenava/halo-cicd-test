create index halodb.idx_gom_schedule_instances_entity_id on
    halodb.gom_schedule_instances (
        entity_id
    );


-- sqlcl_snapshot {"hash":"60da1e280385f66f10f69be0f54caf8a63864bd9","type":"INDEX","name":"IDX_GOM_SCHEDULE_INSTANCES_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_SCHEDULE_INSTANCES_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_SCHEDULE_INSTANCES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}