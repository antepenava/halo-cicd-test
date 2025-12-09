create index halodb.idx_gpm_description_u on
    halodb.gom_process_master ( upper(substr(master_description, 1, 1500)) );


-- sqlcl_snapshot {"hash":"f62dc8a37fa6501963c336560d7a76da47174286","type":"INDEX","name":"IDX_GPM_DESCRIPTION_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_DESCRIPTION_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(SUBSTR(\"MASTER_DESCRIPTION\",1,1500))</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}