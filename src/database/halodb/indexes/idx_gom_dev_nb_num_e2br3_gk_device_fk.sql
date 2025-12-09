create index halodb.idx_gom_dev_nb_num_e2br3_gk_device_fk on
    halodb.gom_dev_nb_num (
        gom_e2br3_g_k_device_id
    );


-- sqlcl_snapshot {"hash":"d0e26b46e8f53988941c6a1601fc142d7ad75866","type":"INDEX","name":"IDX_GOM_DEV_NB_NUM_E2BR3_GK_DEVICE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_NB_NUM_E2BR3_GK_DEVICE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_NB_NUM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_E2BR3_G_K_DEVICE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}