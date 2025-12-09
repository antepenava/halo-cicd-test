create index halodb.gom_process_master_x_prod_ak on
    halodb.gom_process_master_x_product (
        gxp_master_id,
        gxp_revision
    );


-- sqlcl_snapshot {"hash":"4522d8562f04cf5ac81ec5bb2076f471b978024f","type":"INDEX","name":"GOM_PROCESS_MASTER_X_PROD_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_X_PROD_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_PRODUCT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GXP_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GXP_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}