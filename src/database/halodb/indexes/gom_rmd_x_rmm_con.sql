create unique index halodb.gom_rmd_x_rmm_con on
    halodb.gom_rmd_x_rmm (
        rxr_rmdid,
        rxr_rmmid,
        rmd_revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"0db3a8fa885dcdadd0eef8dd2ef936d2f33a26c6","type":"INDEX","name":"GOM_RMD_X_RMM_CON","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_RMD_X_RMM_CON</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RMD_X_RMM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RXR_RMDID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RXR_RMMID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RMD_REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}