create unique index halodb.idx_gom_data_loader_staging_final_id on
    halodb.gom_data_loader_staging_final (
        id
    );


-- sqlcl_snapshot {"hash":"0349d46d2a42a01957dfb279cd81682925760beb","type":"INDEX","name":"IDX_GOM_DATA_LOADER_STAGING_FINAL_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DATA_LOADER_STAGING_FINAL_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DATA_LOADER_STAGING_FINAL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}