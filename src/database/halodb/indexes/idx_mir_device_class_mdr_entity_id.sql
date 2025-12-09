create index halodb.idx_mir_device_class_mdr_entity_id on
    halodb.mir_device_class_mdr (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1e58465c9997c9240a9f3677305ab7ac710f4d8f","type":"INDEX","name":"IDX_MIR_DEVICE_CLASS_MDR_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_CLASS_MDR_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_CLASS_MDR</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}