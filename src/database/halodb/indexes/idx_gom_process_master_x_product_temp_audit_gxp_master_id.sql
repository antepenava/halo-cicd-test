create index halodb.idx_gom_process_master_x_product_temp_audit_gxp_master_id on
    halodb.gom_process_master_x_product_temp_audit (
        gxp_master_id
    );


-- sqlcl_snapshot {"hash":"56d01baf54dd295930ba7fee0d5e377c3893bdce","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT_GXP_MASTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT_GXP_MASTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_PRODUCT_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GXP_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}