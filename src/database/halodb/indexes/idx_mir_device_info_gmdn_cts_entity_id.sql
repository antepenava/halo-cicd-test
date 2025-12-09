create index halodb.idx_mir_device_info_gmdn_cts_entity_id on
    halodb.mir_device_info_gmdn_cts (
        entity_id
    );


-- sqlcl_snapshot {"hash":"3a3255a21debd2bf608be185f28f2c3edc6b7101","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_GMDN_CTS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_GMDN_CTS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO_GMDN_CTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}