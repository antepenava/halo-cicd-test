create index halodb.idx_gom_orgentity_x_study_entity_id on
    halodb.gom_orgentity_x_study (
        entity_id
    );


-- sqlcl_snapshot {"hash":"7170fad992b466cb7153121eaa94df7c538b7f07","type":"INDEX","name":"IDX_GOM_ORGENTITY_X_STUDY_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITY_X_STUDY_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITY_X_STUDY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}