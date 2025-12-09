create index halodb.idx_gom_process_master_temp_aud_id on
    halodb.gom_process_master_temp_audit (
        master_id
    );


-- sqlcl_snapshot {"hash":"1d1097a18963583199ef5ce8f694c49f897af927","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_TEMP_AUD_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_TEMP_AUD_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}