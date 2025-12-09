create index halodb.idx_gom_rms_x_risk_entity_id on
    halodb.gom_rms_x_risk (
        entity_id
    );


-- sqlcl_snapshot {"hash":"87702c14bdce70c0b76acc0cb84ba56c1dd2b3c2","type":"INDEX","name":"IDX_GOM_RMS_X_RISK_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RMS_X_RISK_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMS_X_RISK</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}