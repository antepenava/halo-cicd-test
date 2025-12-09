create index halodb.idx_gom_risk_x_rmm_entity_id on
    halodb.gom_risk_x_rmm (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e25411dd0529410c5be1f5f6f4389594c5e089d1","type":"INDEX","name":"IDX_GOM_RISK_X_RMM_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RISK_X_RMM_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RISK_X_RMM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}