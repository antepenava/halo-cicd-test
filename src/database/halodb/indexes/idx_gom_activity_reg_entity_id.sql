create index halodb.idx_gom_activity_reg_entity_id on
    halodb.gom_activity_reg (
        entity_id
    );


-- sqlcl_snapshot {"hash":"b2a940aa5d8f4e9dcbf4d9ba5b35f22ed967330e","type":"INDEX","name":"IDX_GOM_ACTIVITY_REG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ACTIVITY_REG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ACTIVITY_REG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}