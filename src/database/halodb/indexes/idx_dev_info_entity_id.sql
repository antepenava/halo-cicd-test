create index halodb.idx_dev_info_entity_id on
    halodb.gom_e2br3_g_k_device (
        entity_id
    );


-- sqlcl_snapshot {"hash":"ad8cd7ebfb6789882da1a56a8b78c117c7cd1e9f","type":"INDEX","name":"IDX_DEV_INFO_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_DEV_INFO_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}